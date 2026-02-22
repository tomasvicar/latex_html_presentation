# LaTeX + Python Docker Project

This repository contains a LaTeX document with Python support, packaged in a Docker container for reproducible builds.

> **⚠️ Important: Overleaf Compatibility**  
> This project is synced with Overleaf. Before committing any changes:
> - Test compilation on Overleaf to ensure compatibility
> - Verify all package versions are supported by Overleaf
> - Check that file paths and references work in both environments
> - Ensure Python scripts (if any) run correctly on Overleaf's system
> - Avoid adding packages or features not available on Overleaf's TeX Live distribution

## 🐳 Docker Image

The Docker image is automatically built and published to Docker Hub on every push to the main branch.

**Image:** `YOUR_DOCKERHUB_USERNAME/test-github-overleaf`

### Available Tags
- `latest` - Latest build from the main branch
- `main` - Latest build from the main branch
- `<version>` - Semantic version tags (e.g., `v1.0.0`)
- `<branch>-<sha>` - Branch-specific builds with commit SHA

## 🚀 Quick Start

### Using the Pre-built Docker Image

Pull and run the image to build the LaTeX document:

```bash
docker pull YOUR_DOCKERHUB_USERNAME/test-github-overleaf:latest
docker run --rm -v $(pwd):/workspace YOUR_DOCKERHUB_USERNAME/test-github-overleaf:latest
```

The PDF will be generated in your current directory.

### Building Locally

Build the Docker image:

```bash
docker build -t test-github-overleaf .
```

Run the container to compile the LaTeX document:

```bash
docker run --rm -v $(pwd):/workspace test-github-overleaf
```

### Manual LaTeX Compilation

To compile manually inside the container:

```bash
docker run -it --rm -v $(pwd):/workspace test-github-overleaf bash
# Inside the container:
latexmk -pdf -interaction=nonstopmode main.tex
```

## 📦 What's Included

The Docker image includes:
- **LaTeX**: Full TeX Live distribution with recommended packages
- **Python 3**: For running Python scripts
- **uv**: Fast Python package manager
- **latexmk**: Automated LaTeX document compilation
- **biber**: Bibliography processor

### LaTeX Packages
- texlive-latex-recommended
- texlive-latex-extra
- texlive-fonts-recommended
- texlive-bibtex-extra
- texlive-science
- texlive-pictures
- texlive-lang-european

## 🔄 Automated Builds (GitHub Actions)

This repository uses GitHub Actions to automatically build and publish Docker images.

### Setup Instructions

1. **Create Docker Hub Access Token**
   - Go to [Docker Hub](https://hub.docker.com/)
   - Navigate to Account Settings → Security → Access Tokens
   - Create a new access token with Read & Write permissions

2. **Add GitHub Secrets**
   - Go to your GitHub repository → Settings → Secrets and variables → Actions
   - Add the following secrets:
     - `DOCKERHUB_USERNAME`: Your Docker Hub username
     - `DOCKERHUB_TOKEN`: Your Docker Hub access token

3. **Push to Trigger Build**
   ```bash
   git add .
   git commit -m "Update project"
   git push
   ```

The workflow will automatically:
- ✅ Build the Docker image
- ✅ Run tests (compile LaTeX document)
- ✅ Push to Docker Hub (on main branch)
- ✅ Tag with version numbers (on git tags)
- ✅ Support multi-platform builds (amd64, arm64)

### Creating a Release

To create a versioned release:

```bash
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0
```

This will create Docker images tagged as:
- `YOUR_DOCKERHUB_USERNAME/test-github-overleaf:1.0.0`
- `YOUR_DOCKERHUB_USERNAME/test-github-overleaf:1.0`
- `YOUR_DOCKERHUB_USERNAME/test-github-overleaf:1`
- `YOUR_DOCKERHUB_USERNAME/test-github-overleaf:latest`

## 🛠️ Development

### Local Development with DevContainer

This project includes a DevContainer configuration for VS Code:

1. Install [Docker Desktop](https://www.docker.com/products/docker-desktop)
2. Install [VS Code](https://code.visualstudio.com/) with the [Dev Containers extension](https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers)
3. Open the repository in VS Code
4. Click "Reopen in Container" when prompted

### Project Structure

```
.
├── .devcontainer/          # VS Code DevContainer configuration
│   ├── devcontainer.json
│   └── Dockerfile
├── .github/
│   └── workflows/
│       └── docker-build-push.yml  # GitHub Actions workflow
├── .dockerignore           # Files to exclude from Docker builds
├── Dockerfile              # Production Docker image
├── pyproject.toml          # Python dependencies
├── uv.lock                 # Lock file for Python dependencies
└── main.tex                # LaTeX document
```

## 📝 Manual Docker Commands

### Build the Image

```bash
docker build -t YOUR_DOCKERHUB_USERNAME/test-github-overleaf:latest .
```

### Tag the Image

```bash
docker tag YOUR_DOCKERHUB_USERNAME/test-github-overleaf:latest YOUR_DOCKERHUB_USERNAME/test-github-overleaf:v1.0.0
```

### Push to Docker Hub

```bash
docker login
docker push YOUR_DOCKERHUB_USERNAME/test-github-overleaf:latest
docker push YOUR_DOCKERHUB_USERNAME/test-github-overleaf:v1.0.0
```

### Run with Custom Command

```bash
docker run --rm -v $(pwd):/workspace YOUR_DOCKERHUB_USERNAME/test-github-overleaf pdflatex main.tex
```

## 🔍 Troubleshooting

### Permission Issues

If you encounter permission issues with generated files:

```bash
docker run --rm -v $(pwd):/workspace --user $(id -u):$(id -g) YOUR_DOCKERHUB_USERNAME/test-github-overleaf
```

### View Container Logs

```bash
docker run --rm -v $(pwd):/workspace YOUR_DOCKERHUB_USERNAME/test-github-overleaf latexmk -pdf -verbose main.tex
```

## 📄 License

[Specify your license here]

## 👤 Author

Tomáš Vičar
