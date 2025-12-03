# Justfile for Galileo Documentation

# Default version (can be overridden with: just publish version=0.4)
version := "0.3"

# Build the documentation
build:
    mdbook build

# Serve the documentation locally with live reload
serve:
    mdbook serve

# Clean the build directory
clean:
    rm -rf book

# Publish documentation to galileo-map.github.io repository
publish version=version:
    #!/usr/bin/env bash
    set -euo pipefail
    echo "Building documentation..."
    mdbook build
    echo "Publishing documentation version {{version}}..."
    rm -rf ../galileo-map.github.io/docs/{{version}}
    mkdir -p ../galileo-map.github.io/docs
    cp -r book ../galileo-map.github.io/docs/{{version}}
    cd ../galileo-map.github.io
    git add docs/{{version}}
    git commit -m "Update documentation v{{version}}"
    git push
    echo "Documentation published successfully!"

# Publish nightly documentation
publish-nightly:
    #!/usr/bin/env bash
    set -euo pipefail
    echo "Building documentation..."
    mdbook build
    echo "Publishing nightly documentation..."
    rm -rf ../galileo-map.github.io/docs/nightly
    mkdir -p ../galileo-map.github.io/docs
    cp -r book ../galileo-map.github.io/docs/nightly
    cd ../galileo-map.github.io
    git add docs/nightly
    git commit -m "Update documentation (nightly)"
    git push
    echo "Nightly documentation published successfully!"

# List available commands
help:
    @just --list
