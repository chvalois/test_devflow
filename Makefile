# Makefile for Python development with uv
# Provides convenient commands for common development tasks

.PHONY: help setup install install-dev install-test dev test coverage format lint typecheck clean shell info

# Default target
help:
	@echo "Available commands:"
	@echo "  setup        - Set up virtual environment and install dependencies"
	@echo "  install      - Install all dependencies"
	@echo "  install-dev  - Install development dependencies"
	@echo "  install-test - Install test dependencies"
	@echo "  dev          - Start development server"
	@echo "  test         - Run tests"
	@echo "  coverage     - Run tests with coverage"
	@echo "  format       - Format code with black and isort"
	@echo "  lint         - Run code linting"
	@echo "  typecheck    - Run type checking"
	@echo "  clean        - Clean up cache files"
	@echo "  shell        - Open shell in virtual environment"
	@echo "  info         - Show environment information"

# Set up environment
setup:
	./scripts/setup-env.sh

# Install dependencies
install:
	uv sync

install-dev:
	uv sync --extra dev

install-test:
	uv sync --extra test

# Development server
dev:
	uv run python -m app.main

# Testing
test:
	uv run pytest -v

coverage:
	uv run pytest --cov=app --cov-report=html --cov-report=term-missing

# Code quality
format:
	uv run black app tests
	uv run isort app tests

lint:
	uv run flake8 app tests

typecheck:
	uv run mypy app

# Utilities
clean:
	find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
	find . -name "*.pyc" -delete
	find . -name "*.pyo" -delete
	find . -name "*.pyd" -delete
	find . -name ".coverage" -delete
	find . -name "*.egg-info" -type d -exec rm -rf {} + 2>/dev/null || true
	rm -rf build/ dist/ htmlcov/ .pytest_cache/ .mypy_cache/ .coverage.*

shell:
	@echo "Opening shell in virtual environment..."
	@bash -c "source .venv/bin/activate && exec bash --rcfile <(echo \"PS1='(venv) \u@\h:\w\$$ '\")"

info:
	./scripts/dev-commands.sh info