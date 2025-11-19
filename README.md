# Chris Vo - Resume

This repository contains the source code for my professional resume, built using LaTeX. The build process is containerized using Docker to ensure consistency and avoid local dependency management.

## Prerequisites

- **Docker**: Ensure Docker is installed and running on your machine.

## Setup

The build process uses the `texlive/texlive` Docker image. While the build command will automatically pull this image if it's missing, you can pre-fetch it manually (note: this image is large):

```bash
docker pull texlive/texlive
```

## Quick Start

To generate the PDF resume, simply run:

```bash
make resume
```

This command will:
1.  Download the `texlive/texlive` Docker image (if not already present).
2.  Compile `resume.tex` using `pdflatex`.
3.  Generate `resume.pdf` in your current directory.

## Workflow

### 1. Edit Content
Open `resume.tex` in your preferred editor. The file is structured into clear sections:
-   **Heading**: Name and contact details.
-   **Experience**: Employment history (`\resumeSubheading` blocks).
-   **Projects**: Personal and professional projects.
-   **Education**: Academic background.
-   **Certifications**: Professional certifications.

### 2. Build
Run the build command to verify your changes:
```bash
make resume
```

### 3. Clean (Optional)
To remove build artifacts (logs, aux files, and the PDF):
```bash
make clean
```

## Customization

The `Makefile` is configured to use the official `texlive/texlive` image. If you wish to use a different image or a local one, you can override the `IMAGE` variable:

```bash
make resume IMAGE=your-custom-image
```
