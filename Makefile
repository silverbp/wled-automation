.PHONY: help run build container-run container-stop clean

# Default target
help:
	@echo "Available targets:"
	@echo "  run            - Run the application locally using uv"
	@echo "  build          - Build the container image"
	@echo "  container-run  - Build and run the container"
	@echo "  container-stop - Stop the running container"
	@echo "  clean          - Remove container images and uv cache"

# Run locally with uv
run:
	uv run main.py

# Build container image
build:
	container build -t silverbp/wled-automation:latest .

# Build and run container
container-run: build
	container run --name wled-automation --rm silverbp/wled-automation:latest

# Run container in background
container-run-bg: build
	container run --name wled-automation -d silverbp/wled-automation:latest
	@echo "Container started in background. Use 'make container-stop' to stop it."

# Stop container
container-stop:
	container stop wled-automation || true

# Clean up
clean:
	container image rm silverbp/wled-automation:latest || true
	uv cache clean || true
