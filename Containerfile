FROM docker.io/nixos/nix:2.36.0 AS base

ENV NIX_CONFIG="experimental-features = nix-command flakes"

FROM base AS latex-tools
RUN nix profile install github:NixOS/nixpkgs/nixos-26.05#texliveFull
RUN nix profile install github:NixOS/nixpkgs/nixos-26.05#librsvg

RUN nix profile install github:NixOS/nixpkgs/nixos-26.05#dejavu_fonts

ENV PATH="/nix/var/nix/profiles/default/bin:/root/.nix-profile/bin:${PATH}"
ENV OSFONTDIR="/root/.nix-profile/share/fonts/truetype"

FROM latex-tools AS Pdf

WORKDIR /book

COPY . .

RUN nix develop --command bash -lc 'quarto render --profile pdf --to pdf'

FROM base AS html

WORKDIR /book

COPY . .

RUN nix develop --command bash -lc 'quarto render'
