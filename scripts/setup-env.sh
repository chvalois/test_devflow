#!/bin/bash

# Python Virtual Environment Setup Script with uv
# This script initializes a Python virtual environment using uv package manager

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Project root directory
PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VENV_PATH="${PROJECT_ROOT}/.venv"

echo -e "${BLUE}=== Python Virtual Environment Setup with uv ===${NC}"
echo "Project root: ${PROJECT_ROOT}"

# Check if uv is installed
if ! command -v uv &> /dev/null; then
    echo -e "${RED}Error: uv is not installed${NC}"
    echo "Please install uv first: curl -LsSf https://astral.sh/uv/install.sh | sh"
    exit 1
fi

echo -e "${GREEN}✓ uv is installed: $(uv --version)${NC}"

# Check Python 3 availability
if ! command -v python3 &> /dev/null; then
    echo -e "${RED}Error: python3 is not available${NC}"
    echo "Please install Python 3.8 or higher"
    exit 1
fi

PYTHON_VERSION=$(python3 --version 2>&1)
echo -e "${GREEN}✓ Python is available: ${PYTHON_VERSION}${NC}"

# Navigate to project root
cd "${PROJECT_ROOT}"

# Check if pyproject.toml exists
if [ ! -f "pyproject.toml" ]; then
    echo -e "${RED}Error: pyproject.toml not found in project root${NC}"
    exit 1
fi

echo -e "${GREEN}✓ pyproject.toml found${NC}"

# Remove existing virtual environment if it exists
if [ -d "${VENV_PATH}" ]; then
    echo -e "${YELLOW}Removing existing virtual environment...${NC}"
    rm -rf "${VENV_PATH}"
fi

# Create virtual environment with uv
echo -e "${BLUE}Creating virtual environment with uv...${NC}"
uv venv .venv --python python3

# Verify virtual environment was created
if [ ! -d "${VENV_PATH}" ]; then
    echo -e "${RED}Error: Failed to create virtual environment${NC}"
    exit 1
fi

echo -e "${GREEN}✓ Virtual environment created at ${VENV_PATH}${NC}"

# Install dependencies directly without building the project yet
echo -e "${BLUE}Installing core dependencies...${NC}"
uv pip install fastapi uvicorn sqlalchemy psycopg2-binary alembic python-jose passlib python-multipart pydantic pydantic-settings python-dotenv httpx python-dateutil pytz

# Check if we want to install development dependencies
read -p "Install development dependencies? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${BLUE}Installing development dependencies...${NC}"
    uv pip install pytest pytest-asyncio pytest-cov httpx black isort flake8 mypy pre-commit watchdog ipython mkdocs mkdocs-material
fi

# Check if we want to install test dependencies
read -p "Install test dependencies? (y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo -e "${BLUE}Installing test dependencies...${NC}"
    uv pip install pytest pytest-asyncio pytest-cov httpx factory-boy faker
fi

echo -e "${GREEN}✓ Dependencies installed successfully${NC}"

# Create activation helper
cat > "${PROJECT_ROOT}/activate.sh" << 'EOF'
#!/bin/bash
# Quick activation script for the virtual environment
source .venv/bin/activate
echo "Virtual environment activated!"
echo "Python: $(python --version)"
echo "Location: $(which python)"
EOF

chmod +x "${PROJECT_ROOT}/activate.sh"

# Create project structure
echo -e "${BLUE}Creating basic project structure...${NC}"
mkdir -p app tests docs config

# Create basic app structure
if [ ! -f "app/__init__.py" ]; then
    touch app/__init__.py
fi

if [ ! -f "app/main.py" ]; then
    cat > app/main.py << 'EOF'
"""
Main application entry point
"""
from fastapi import FastAPI

app = FastAPI(
    title="Test DevFlow API",
    description="Development workflow test environment",
    version="0.1.0"
)


@app.get("/")
async def root():
    return {"message": "Hello from Test DevFlow!"}


@app.get("/health")
async def health_check():
    return {"status": "healthy"}


def start_dev_server():
    """Development server entry point"""
    import uvicorn
    uvicorn.run(
        "app.main:app",
        host="127.0.0.1",
        port=8000,
        reload=True,
        log_level="info"
    )


if __name__ == "__main__":
    start_dev_server()
EOF
fi

# Create basic test structure
if [ ! -f "tests/__init__.py" ]; then
    touch tests/__init__.py
fi

if [ ! -f "tests/test_main.py" ]; then
    cat > tests/test_main.py << 'EOF'
"""
Basic tests for the main application
"""
import pytest
from fastapi.testclient import TestClient

from app.main import app

client = TestClient(app)


def test_root():
    """Test root endpoint"""
    response = client.get("/")
    assert response.status_code == 200
    assert response.json() == {"message": "Hello from Test DevFlow!"}


def test_health_check():
    """Test health check endpoint"""
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json() == {"status": "healthy"}
EOF
fi

echo -e "${GREEN}✓ Basic project structure created${NC}"

# Final instructions
echo -e "${GREEN}"
echo "====================================="
echo "🎉 Virtual Environment Setup Complete!"
echo "====================================="
echo -e "${NC}"
echo "To activate the virtual environment:"
echo -e "${BLUE}  source .venv/bin/activate${NC}"
echo "  OR"
echo -e "${BLUE}  ./activate.sh${NC}"
echo ""
echo "To run the development server:"
echo -e "${BLUE}  uv run python -m app.main${NC}"
echo "  OR (after activation):"
echo -e "${BLUE}  python -m app.main${NC}"
echo ""
echo "To run tests:"
echo -e "${BLUE}  uv run pytest${NC}"
echo ""
echo "To install new packages:"
echo -e "${BLUE}  uv add <package-name>${NC}"
echo ""
echo "To install dev packages:"
echo -e "${BLUE}  uv add --group dev <package-name>${NC}"
echo ""
echo "Virtual environment location: ${VENV_PATH}"
echo -e "${GREEN}Happy coding! 🚀${NC}"