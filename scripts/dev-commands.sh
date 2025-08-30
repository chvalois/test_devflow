#!/bin/bash

# Development Commands Helper Script
# Collection of useful commands for Python development with uv

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Project root directory
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${PROJECT_ROOT}"

# Helper function to check if virtual environment exists
check_venv() {
    if [ ! -d ".venv" ]; then
        echo -e "${RED}Error: Virtual environment not found${NC}"
        echo "Run './scripts/setup-env.sh' first to create the virtual environment"
        exit 1
    fi
}

# Show usage information
usage() {
    echo -e "${BLUE}Development Commands Helper${NC}"
    echo "Usage: $0 [command]"
    echo ""
    echo "Commands:"
    echo "  install-deps    Install all dependencies"
    echo "  install-dev     Install development dependencies"
    echo "  install-test    Install test dependencies"
    echo "  run-dev         Start development server"
    echo "  run-tests       Run all tests"
    echo "  run-coverage    Run tests with coverage"
    echo "  format-code     Format code with black and isort"
    echo "  lint-code       Run code linting"
    echo "  type-check      Run type checking with mypy"
    echo "  clean           Clean up cache files and build artifacts"
    echo "  shell           Open interactive shell in virtual environment"
    echo "  info            Show environment information"
    echo "  help            Show this help message"
}

# Install all dependencies
install_deps() {
    check_venv
    echo -e "${BLUE}Installing all dependencies...${NC}"
    uv sync
    echo -e "${GREEN}✓ Dependencies installed${NC}"
}

# Install development dependencies
install_dev() {
    check_venv
    echo -e "${BLUE}Installing development dependencies...${NC}"
    uv sync --extra dev
    echo -e "${GREEN}✓ Development dependencies installed${NC}"
}

# Install test dependencies
install_test() {
    check_venv
    echo -e "${BLUE}Installing test dependencies...${NC}"
    uv sync --extra test
    echo -e "${GREEN}✓ Test dependencies installed${NC}"
}

# Start development server
run_dev() {
    check_venv
    echo -e "${BLUE}Starting development server...${NC}"
    echo "Server will be available at: http://127.0.0.1:8000"
    echo "Press Ctrl+C to stop"
    echo ""
    uv run python -m app.main
}

# Run tests
run_tests() {
    check_venv
    echo -e "${BLUE}Running tests...${NC}"
    uv run pytest -v
}

# Run tests with coverage
run_coverage() {
    check_venv
    echo -e "${BLUE}Running tests with coverage...${NC}"
    uv run pytest --cov=app --cov-report=html --cov-report=term-missing
    echo -e "${GREEN}✓ Coverage report generated in htmlcov/index.html${NC}"
}

# Format code
format_code() {
    check_venv
    echo -e "${BLUE}Formatting code with black and isort...${NC}"
    uv run black app tests
    uv run isort app tests
    echo -e "${GREEN}✓ Code formatted${NC}"
}

# Lint code
lint_code() {
    check_venv
    echo -e "${BLUE}Running code linting...${NC}"
    uv run flake8 app tests
    echo -e "${GREEN}✓ Linting complete${NC}"
}

# Type checking
type_check() {
    check_venv
    echo -e "${BLUE}Running type checking with mypy...${NC}"
    uv run mypy app
    echo -e "${GREEN}✓ Type checking complete${NC}"
}

# Clean up
clean() {
    echo -e "${BLUE}Cleaning up cache files and build artifacts...${NC}"
    find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
    find . -name "*.pyc" -delete
    find . -name "*.pyo" -delete
    find . -name "*.pyd" -delete
    find . -name ".coverage" -delete
    find . -name "*.egg-info" -type d -exec rm -rf {} + 2>/dev/null || true
    rm -rf build/ dist/ htmlcov/ .pytest_cache/ .mypy_cache/ .coverage.*
    echo -e "${GREEN}✓ Cleanup complete${NC}"
}

# Open interactive shell
open_shell() {
    check_venv
    echo -e "${BLUE}Opening interactive shell in virtual environment...${NC}"
    echo "Type 'exit' to return to normal shell"
    echo ""
    source .venv/bin/activate && exec bash --rcfile <(echo "PS1='(venv) \u@\h:\w\$ '")
}

# Show environment information
show_info() {
    echo -e "${BLUE}Environment Information${NC}"
    echo "==================="
    echo "Project root: ${PROJECT_ROOT}"
    
    if [ -d ".venv" ]; then
        echo -e "${GREEN}✓ Virtual environment: Present${NC}"
        echo "Virtual environment path: ${PROJECT_ROOT}/.venv"
        
        # Activate venv and show Python info
        source .venv/bin/activate
        echo "Python version: $(python --version)"
        echo "Python location: $(which python)"
        echo "pip location: $(which pip 2>/dev/null || echo 'Not available (using uv)')"
        
        # Show installed packages
        echo ""
        echo "Installed packages:"
        uv pip list --format=columns 2>/dev/null || echo "Use 'uv pip list' to see installed packages"
    else
        echo -e "${RED}✗ Virtual environment: Not found${NC}"
        echo "Run './scripts/setup-env.sh' to create the virtual environment"
    fi
    
    echo ""
    echo "uv version: $(uv --version 2>/dev/null || echo 'Not installed')"
    echo "Git status:"
    git status --porcelain | head -5 || echo "Not a git repository"
}

# Main command dispatcher
case "$1" in
    "install-deps")
        install_deps
        ;;
    "install-dev")
        install_dev
        ;;
    "install-test")
        install_test
        ;;
    "run-dev")
        run_dev
        ;;
    "run-tests")
        run_tests
        ;;
    "run-coverage")
        run_coverage
        ;;
    "format-code")
        format_code
        ;;
    "lint-code")
        lint_code
        ;;
    "type-check")
        type_check
        ;;
    "clean")
        clean
        ;;
    "shell")
        open_shell
        ;;
    "info")
        show_info
        ;;
    "help"|"")
        usage
        ;;
    *)
        echo -e "${RED}Error: Unknown command '$1'${NC}"
        echo ""
        usage
        exit 1
        ;;
esac