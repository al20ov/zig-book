## HTML build

Build the image:

```bash
podman build -t zig-book:latest .
```

Then, extract the HTML build from the image

```bash
podman create --name zig-book-extract zig-book:latest
podman cp zig-book-extract:/book/docs ./zig-book-html
podman rm zig-book-extract
```

## PDF build with LaTeX

```bash
podman build --target pdf -t zig-book:pdf .
```

Then, extract the PDF from the image

```bash
mkdir -p zig-book-pdf
podman create --name zig-book-pdf-extract zig-book:pdf
podman cp zig-book-pdf-extract:/book/docs/zig-book.pdf zig-book-pdf/
podman rm zig-book-pdf-extract
```
