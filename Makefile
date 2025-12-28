# FlatCAM Makefile
# Usage:
#   make install   - Create venv and install dependencies
#   make run       - Run the application
#   make test      - Run tests
#   make clean     - Remove venv and cached files

PYTHON := python3
VENV := venv
VENV_BIN := $(VENV)/bin
VENV_PYTHON := $(VENV_BIN)/python
VENV_PIP := $(VENV_BIN)/pip

.PHONY: all install run test clean help

all: install

help:
	@echo "FlatCAM Makefile"
	@echo ""
	@echo "Usage:"
	@echo "  make install   - Create virtual environment and install dependencies"
	@echo "  make run       - Run the FlatCAM application"
	@echo "  make test      - Run the test suite"
	@echo "  make clean     - Remove virtual environment and cached files"
	@echo ""

# Create virtual environment
$(VENV):
	$(PYTHON) -m venv $(VENV)

# Install dependencies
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

# Clean up
clean:
	rm -rf $(VENV)
	rm -rf __pycache__
	rm -rf .pytest_cache
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name "*.pyc" -delete 2>/dev/null || true
	@echo "Cleaned up virtual environment and cache files."
