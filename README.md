# WLED Automation

A Python application that prints "Hello World" every 10 seconds (for now).

## Requirements

- **[uv](https://github.com/astral-sh/uv)** - Python package manager
- **Apple Container CLI** - Required for building and running containers on macOS (available on macOS 15+)
  - Check if installed: `container --version`
  - Install if needed: Follow [Apple's documentation](https://developer.apple.com/documentation/containerplatform)

## Development

This project uses [uv](https://github.com/astral-sh/uv) for Python package management and Apple's `container` command for containerization.

### Quick Start with Makefile

```bash
# Run locally with uv
make run

# Build container image
make build

# Build and run container
make container-run

# Run container in background
make container-run-bg

# Stop running container
make container-stop

# View all available commands
make help
```

### Running locally

```bash
uv run main.py
```

## Containers

### Build the image

```bash
container build -t silverbp/wled-automation:latest .
```

### Run the container

```bash
container run silverbp/wled-automation:latest
```

## CI/CD

The project includes a GitHub Actions workflow that automatically builds and pushes Docker images to Docker Hub.

**Note:** The CI/CD pipeline uses Docker in GitHub Actions (Linux environment), while local development on macOS uses Apple's `container` command. Both are compatible with the same Dockerfile.

### Setup

To enable automatic Docker image publishing, add the following secrets to your GitHub repository:

- `DOCKER_USERNAME`: Your Docker Hub username
- `DOCKER_PASSWORD`: Your Docker Hub password or access token

### Triggers

- **Push to main**: Builds and pushes image with `main` tag
- **Tags (v*)**: Builds and pushes with semantic version tags
- **Pull requests**: Builds only (does not push)

### Image tags

Images are automatically tagged with:
- Branch name (e.g., `main`)
- Git SHA
- Semantic versions from git tags (e.g., `v1.0.0` � `1.0.0`, `1.0`, `1`)
