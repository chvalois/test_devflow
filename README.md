# Test DevFlow

A development workflow test environment showcasing modern Python backend development with agent-based workflows.

## Features

- **Modern Python Stack**: FastAPI, SQLAlchemy, Pydantic
- **uv Package Manager**: Fast dependency management and virtual environments
- **Agent-Based Development**: Structured workflow with specialized agents
- **Testing Framework**: pytest with asyncio support
- **Code Quality**: black, isort, flake8, mypy
- **Development Tools**: Comprehensive scripts and helpers

## Quick Start

### Prerequisites

- Python 3.10 or higher
- uv package manager
- Git

### Setup

1. **Clone and enter the repository**:
   ```bash
   git clone <repository-url>
   cd test_devflow
   ```

2. **Set up the Python environment**:
   ```bash
   ./scripts/setup-env.sh
   ```

3. **Activate the virtual environment**:
   ```bash
   source .venv/bin/activate
   # or
   ./activate.sh
   ```

4. **Start the development server**:
   ```bash
   make dev
   # or
   python -m app.main
   ```

5. **Visit the application**:
   - API: http://127.0.0.1:8000
   - Docs: http://127.0.0.1:8000/docs

## Development Commands

### Using Make (Recommended)

```bash
make help          # Show available commands
make setup         # Set up virtual environment
make dev           # Start development server
make test          # Run tests
make coverage      # Run tests with coverage
make format        # Format code
make lint          # Lint code
make typecheck     # Type checking
make clean         # Clean cache files
make info          # Show environment info
```

### Using Helper Scripts

```bash
./scripts/dev-commands.sh help        # Show available commands
./scripts/dev-commands.sh run-dev     # Start development server
./scripts/dev-commands.sh run-tests   # Run tests
./scripts/dev-commands.sh format-code # Format code
./scripts/dev-commands.sh info        # Environment information
```

## Project Structure

```
test_devflow/
├── .venv/                    # Virtual environment (auto-created)
├── app/                      # Main application
│   ├── __init__.py
│   └── main.py              # FastAPI app
├── tests/                    # Test suite
│   ├── __init__.py
│   └── test_main.py         # Basic tests
├── scripts/                  # Development scripts
│   ├── setup-env.sh         # Environment setup
│   └── dev-commands.sh      # Command helpers
├── docs/                     # Documentation
│   └── PYTHON_ENVIRONMENT.md
├── config/                   # Configuration files
├── .claude/                  # Agent configurations
├── pyproject.toml           # Python project config
├── Makefile                 # Development shortcuts
├── .gitignore              # Git ignore patterns
└── README.md               # This file
```

## Agent-Based Development

This project implements a specialized development workflow with three distinct agent roles:

- **product-owner**: Creates User Stories and requirements
- **dev-frontend**: React/TypeScript frontend development  
- **dev-backend**: Node.js/Express backend development

Each agent follows structured approaches for architecture, implementation, testing, documentation, and Git workflows.

## Technology Stack

### Backend
- **FastAPI**: Modern, fast web framework for building APIs
- **Uvicorn**: Lightning-fast ASGI server
- **SQLAlchemy**: Powerful SQL toolkit and ORM
- **Alembic**: Database migration tool
- **Pydantic**: Data validation using Python type annotations
- **PostgreSQL**: Production-ready database

### Development Tools
- **uv**: Fast Python package installer and resolver
- **pytest**: Testing framework with asyncio support
- **black**: Uncompromising code formatter
- **isort**: Import statement organizer
- **flake8**: Code linter
- **mypy**: Static type checker
- **pre-commit**: Git hook management

### Workflow Tools
- **Linear**: Issue tracking and project management
- **MCP Servers**: Enhanced tooling capabilities
- **Playwright**: Browser automation for testing

## Configuration

### Environment Variables

Create a `.env` file for local development:

```env
# Database
DATABASE_URL=postgresql://user:password@localhost:5432/testdb

# API Settings
API_HOST=127.0.0.1
API_PORT=8000
DEBUG=true

# Security
SECRET_KEY=your-secret-key-here
```

### Python Dependencies

Dependencies are managed in `pyproject.toml`:

- **Core dependencies**: Required for runtime
- **Dev dependencies**: Development tools (`--extra dev`)
- **Test dependencies**: Testing tools (`--extra test`)

## Testing

### Running Tests

```bash
# Run all tests
make test

# Run with coverage
make coverage

# Run specific test file
pytest tests/test_main.py -v

# Run in watch mode
pytest --watch
```

### Writing Tests

Tests use pytest with FastAPI's TestClient:

```python
from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_endpoint():
    response = client.get("/")
    assert response.status_code == 200
```

## Code Quality

### Formatting

Code is automatically formatted using:
- **black**: Main code formatter
- **isort**: Import statement organizer

```bash
make format
# or
black app tests
isort app tests
```

### Linting and Type Checking

```bash
make lint       # flake8 linting
make typecheck  # mypy type checking
```

### Pre-commit Hooks

Install pre-commit hooks for automatic code quality checks:

```bash
pre-commit install
```

## Documentation

- **README.md**: This overview document
- **docs/PYTHON_ENVIRONMENT.md**: Detailed environment setup guide
- **API Docs**: Auto-generated at http://127.0.0.1:8000/docs
- **Code Comments**: Inline documentation for complex logic

## Contributing

1. **Set up the development environment**:
   ```bash
   ./scripts/setup-env.sh
   ```

2. **Create a feature branch**:
   ```bash
   git checkout -b feature/your-feature-name
   ```

3. **Make your changes** following the code quality standards

4. **Run tests and quality checks**:
   ```bash
   make test
   make format
   make lint
   make typecheck
   ```

5. **Commit your changes**:
   ```bash
   git add .
   git commit -m "feat: add your feature description"
   ```

6. **Push and create a pull request**

## Troubleshooting

### Common Issues

1. **Virtual environment issues**:
   ```bash
   rm -rf .venv
   ./scripts/setup-env.sh
   ```

2. **Dependency conflicts**:
   ```bash
   uv cache clean
   uv sync --refresh
   ```

3. **Permission issues (Windows/WSL)**:
   ```bash
   export UV_LINK_MODE=copy
   ```

### Getting Help

- Check `./scripts/dev-commands.sh help`
- Review `docs/PYTHON_ENVIRONMENT.md`
- Examine logs for setup failures
- Verify `pyproject.toml` configuration

## License

MIT License - see LICENSE file for details.

## Contact

- **Author**: chvalois
- **Email**: chvalois@yahoo.fr
- **Repository**: [GitHub Repository URL]