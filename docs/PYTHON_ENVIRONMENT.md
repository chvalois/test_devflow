# Python Virtual Environment with uv

This document describes the Python virtual environment setup using the `uv` package manager for the test-devflow project.

## Overview

The project uses `uv` as the primary package manager for Python dependency management and virtual environment creation. This provides faster installs, better dependency resolution, and modern Python tooling.

## Prerequisites

- Python 3.10 or higher
- uv package manager (installed globally)

## Quick Start

### Automatic Setup

Run the setup script to create the virtual environment and install dependencies:

```bash
./scripts/setup-env.sh
```

This script will:
- Create a virtual environment in `.venv/`
- Install core dependencies
- Optionally install development and test dependencies
- Create basic project structure
- Generate helper files

### Manual Commands

You can also use individual commands:

```bash
# Create virtual environment
uv venv .venv --python python3

# Install dependencies
uv pip install -r requirements.txt  # or individual packages

# Activate environment
source .venv/bin/activate

# Deactivate environment
deactivate
```

## Project Structure

After running the setup script, the following structure is created:

```
test_devflow/
├── .venv/              # Virtual environment (gitignored)
├── app/                # Main application package
│   ├── __init__.py
│   └── main.py        # FastAPI application
├── tests/              # Test package
│   ├── __init__.py
│   └── test_main.py   # Basic tests
├── scripts/            # Development scripts
│   ├── setup-env.sh   # Environment setup script
│   └── dev-commands.sh # Development commands helper
├── config/             # Configuration files
├── docs/              # Documentation
├── pyproject.toml     # Project configuration and dependencies
├── .gitignore         # Git ignore patterns
├── Makefile          # Development shortcuts
└── activate.sh       # Quick activation helper
```

## Dependency Management

### Core Dependencies

The project includes essential backend development packages:

- **FastAPI**: Modern web framework for APIs
- **Uvicorn**: ASGI server for FastAPI
- **SQLAlchemy**: Database ORM
- **Alembic**: Database migration tool
- **Pydantic**: Data validation and settings management
- **PostgreSQL driver**: Database connectivity

### Development Dependencies

When installing with `--extra dev`:

- **Testing**: pytest, pytest-asyncio, pytest-cov
- **Code Quality**: black, isort, flake8, mypy
- **Development Tools**: pre-commit, watchdog, ipython
- **Documentation**: mkdocs, mkdocs-material

### Installing Dependencies

```bash
# Install core dependencies only
uv sync

# Install with development dependencies  
uv sync --extra dev

# Install with test dependencies
uv sync --extra test

# Add new dependency
uv add package-name

# Add development dependency
uv add --group dev package-name
```

## Development Commands

### Using the Helper Script

The `scripts/dev-commands.sh` script provides convenient commands:

```bash
# Show all available commands
./scripts/dev-commands.sh help

# Start development server
./scripts/dev-commands.sh run-dev

# Run tests
./scripts/dev-commands.sh run-tests

# Format code
./scripts/dev-commands.sh format-code

# Show environment info
./scripts/dev-commands.sh info
```

### Using Makefile

For quick access, use the provided Makefile:

```bash
# Show available commands
make help

# Set up environment
make setup

# Start development server
make dev

# Run tests
make test

# Format code
make format

# Show environment info
make info
```

### Direct Commands

With the virtual environment activated:

```bash
# Start development server
python -m app.main

# Run tests
pytest

# Format code
black app tests
isort app tests

# Type checking
mypy app

# Linting
flake8 app tests
```

## Environment Activation

### Method 1: Direct activation
```bash
source .venv/bin/activate
```

### Method 2: Quick helper
```bash
./activate.sh
```

### Method 3: Development shell
```bash
./scripts/dev-commands.sh shell
```

## Environment Verification

To verify the environment is working correctly:

```bash
# Check Python version and location
python --version
which python

# Test core imports
python -c "import fastapi, uvicorn, sqlalchemy; print('✓ Core dependencies OK')"

# Run tests
pytest tests/test_main.py -v

# Check development tools
python -c "import pytest, black, mypy; print('✓ Dev dependencies OK')"
```

## Configuration

### pyproject.toml

The main configuration file includes:

- **Project metadata**: name, version, description, authors
- **Dependencies**: core and optional dependency groups
- **Tool configurations**: black, isort, mypy, pytest settings
- **Build system**: hatchling backend configuration

### Environment Variables

Create a `.env` file for environment-specific settings:

```bash
# Database
DATABASE_URL=postgresql://user:password@localhost:5432/testdb

# API Settings
API_HOST=127.0.0.1
API_PORT=8000
DEBUG=true

# Security
SECRET_KEY=your-secret-key-here
```

## Troubleshooting

### Common Issues

1. **uv not found**
   ```bash
   # Install uv
   curl -LsSf https://astral.sh/uv/install.sh | sh
   ```

2. **Python version mismatch**
   - Ensure Python 3.10+ is installed
   - Update `requires-python` in pyproject.toml if needed

3. **Dependency conflicts**
   ```bash
   # Clear cache and reinstall
   uv cache clean
   rm -rf .venv
   ./scripts/setup-env.sh
   ```

4. **Permission issues on Windows/WSL**
   ```bash
   # Use copy mode instead of hardlinks
   export UV_LINK_MODE=copy
   ```

### Getting Help

- Run `./scripts/dev-commands.sh help` for available commands
- Check `make help` for Makefile targets
- Review logs in case of setup failures
- Verify `pyproject.toml` configuration

## Best Practices

1. **Always activate the virtual environment** before development
2. **Use uv commands** instead of pip when possible
3. **Pin dependency versions** for production deployments
4. **Run tests** before committing changes
5. **Format code** using black and isort
6. **Type check** with mypy regularly
7. **Keep dependencies updated** but test thoroughly

## Integration with IDEs

### VS Code

Add to `.vscode/settings.json`:

```json
{
    "python.pythonPath": ".venv/bin/python",
    "python.terminal.activateEnvironment": true,
    "python.formatting.provider": "black",
    "python.linting.enabled": true,
    "python.linting.flake8Enabled": true,
    "python.linting.mypyEnabled": true
}
```

### PyCharm

1. Go to Settings > Project > Python Interpreter
2. Select "Existing environment"
3. Choose `.venv/bin/python`

## CI/CD Integration

The virtual environment setup is designed to work with CI/CD systems:

```yaml
# GitHub Actions example
steps:
  - uses: actions/checkout@v4
  - name: Install uv
    run: curl -LsSf https://astral.sh/uv/install.sh | sh
  - name: Set up Python
    run: uv python install 3.11
  - name: Install dependencies
    run: uv sync --extra dev --extra test
  - name: Run tests
    run: uv run pytest
```