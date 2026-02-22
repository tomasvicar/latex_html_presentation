# This Dockerfile is used to build and publish the image to DockerHub.
# The devcontainer uses the pre-built image from DockerHub instead of building locally.
#
# To rebuild and push manually (multi-platform for Mac + Windows):
#   docker buildx create --use
#   docker buildx build --platform linux/amd64,linux/arm64 -t tomasvicar/latex-python:latest --push .
#
# Or for single platform (faster, current machine only):
#   docker build -t tomasvicar/latex-python:latest .
#   docker login
#   docker push tomasvicar/latex-python:latest

FROM debian:bookworm-slim

ENV DEBIAN_FRONTEND=noninteractive

# Install LaTeX toolchain, common utilities, and Python for uv
RUN apt-get update && apt-get install -y --no-install-recommends \
    make \
    git \
    curl \
    perl \
    python3 \
    latexmk \
    biber \
    texlive-latex-recommended \
    texlive-latex-extra \
    texlive-fonts-recommended \
    texlive-fonts-extra \
    texlive-bibtex-extra \
    texlive-science \
    texlive-pictures \
    texlive-lang-european \
    texlive-font-utils \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Install uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

# Create non-root user
RUN useradd -m -s /bin/bash vscode
USER vscode
WORKDIR /workspace

# Copy project files
COPY --chown=vscode:vscode . /workspace/

# Install Python dependencies if pyproject.toml exists
RUN if [ -f pyproject.toml ]; then uv sync; fi

# Default command: build the LaTeX document
CMD ["latexmk", "-pdf", "-interaction=nonstopmode", "main.tex"]
