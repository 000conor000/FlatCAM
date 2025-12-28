# FlatCAM Makefile
# Usage:
#   make install       - Create venv and install dependencies
#   make run           - Run the application
#   make test          - Run tests
#   make clean         - Remove venv and cached files
#   make setup-ubuntu  - Install system dependencies (Ubuntu/Debian)
#   make setup-macos   - Install system dependencies (macOS)

PYTHON := python3
VENV := venv
VENV_BIN := $(VENV)/bin
VENV_PYTHON := $(VENV_BIN)/python
VENV_PIP := $(VENV_BIN)/pip

.PHONY: all install run test clean help setup-ubuntu setup-macos

all: install

help:
	@echo "FlatCAM Makefile"
	@echo ""
	@echo "Usage:"
	@echo "  make install       - Create virtual environment and install dependencies"
	@echo "  make run           - Run the FlatCAM application"
	@echo "  make test          - Run the test suite"
	@echo "  make clean         - Remove virtual environment and cached files"
	@echo "  make setup-ubuntu  - Install system dependencies (Ubuntu/Debian)"
	@echo "  make setup-macos   - Install system dependencies (macOS)"
	@echo ""

# Install system dependencies for Ubuntu/Debian
setup-ubuntu:
	sudo apt-get update
	sudo apt-get install -y \
		python3-dev \
		python3-pip \
		python3-venv \
		libgeos-dev \
		libspatialindex-dev \
		libpng-dev \
		libfreetype6-dev \
		libxcb-xinerama0 \
		libxcb-icccm4 \
		libxcb-image0 \
		libxcb-keysyms1 \
		libxcb-randr0 \
		libxcb-render-util0 \
		libxcb-shape0 \
		libxcb-xfixes0 \
		libxkbcommon-x11-0 \
		libegl1 \
		libgl1-mesa-glx
	@echo ""
	@echo "System dependencies installed. Run 'make install' next."

# Install system dependencies for macOS
setup-macos:
	brew install geos spatialindex freetype libpng
	@echo ""
	@echo "System dependencies installed. Run 'make install' next."

# Create virtual environment
$(VENV):
	$(PYTHON) -m venv $(VENV)

# Install Python dependencies
install: $(VENV)
	$(VENV_PIP) install --upgrade pip
	$(VENV_PIP) install -r requirements.txt
	$(VENV_PIP) install pytest
	@echo ""
	@echo "Installation complete. Run 'make run' to start FlatCAM."

# Run the application
run: $(VENV)
	$(VENV_PYTHON) FlatCAM.py

# Run tests
test: $(VENV)
	QT_QPA_PLATFORM=offscreen $(VENV_PYTHON) -m pytest -v

# Run tests with coverage
test-coverage: $(VENV)
	$(VENV_PIP) install pytest-cov
	QT_QPA_PLATFORM=offscreen $(VENV_PYTHON) -m pytest -v --cov=. --cov-report=html

# Clean up
clean:
	rm -rf $(VENV)
	rm -rf __pycache__
	rm -rf .pytest_cache
	rm -rf htmlcov
	rm -rf .coverage
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete 2>/dev/null || true
	@echo "Cleaned up virtual environment and cache files."
