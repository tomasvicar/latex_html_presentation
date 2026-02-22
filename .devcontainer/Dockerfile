# Dev Container Dockerfile - extends pre-built image with Ghostscript
FROM tomasvicar/latex-python:latest

# Switch to root to install additional packages
USER root

ENV DEBIAN_FRONTEND=noninteractive

# Install Ghostscript for EPS to PDF conversion
RUN apt-get update && apt-get install -y --no-install-recommends \
    ghostscript \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# Switch back to vscode user
USER vscode
WORKDIR /workspace
