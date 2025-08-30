# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Development Workflow

This repository uses a specialized agent-based development workflow with three distinct roles defined in `.claude/agents/`:

### Agent Roles

- **product-owner** - Creates User Stories in Linear format with proper labels (frontend/backend/fullstack)
- **dev-frontend** - React/TypeScript frontend development with Tailwind CSS and Vite
- **dev-backend** - Node.js/Express backend development with PostgreSQL and TypeScript

Each agent follows a structured approach:
1. Architecture planning
2. Implementation
3. Testing (unit and integration)
4. Documentation
5. Git commit with clear messages and PR creation

## MCP Configuration

The repository is configured with MCP servers (`.mcp.json`):
- **context7** - Context management
- **playwright** - Browser automation testing
- **git** - Git operations with author "chvalois <chvalois@yahoo.fr>"
- **linear** - Command line : claude mcp auth linear (ou bien | claude mcp add --transport sse linear https://mcp.linear.app/sse)


## Project Structure

This appears to be a fresh repository setup focused on establishing a development workflow rather than containing application code. The main components are:
- Agent configuration files for role-based development
- MCP server setup for enhanced tooling capabilities
- Git configuration for team collaboration

## Development Standards

Based on the agent configurations:
- **Frontend**: React, TypeScript, Tailwind CSS, Vite, Testing Library, mobile-first responsive design
- **Backend**: Node.js, Express, PostgreSQL, TypeScript, OpenAPI/Swagger documentation, comprehensive error handling
- **Testing**: Systematic unit and integration testing for all components
- **Security**: Authentication, CORS, rate limiting for APIs
- **Workflow**: Linear integration for project management, structured PR process