# BESS Modeling Task Runner

# Install dependencies (Phase 1: minimal)
install:
    uv sync
    echo "✓ Python dependencies installed"
    echo "Note: Phase 2 will add npm install for frontend"

# Run Jupyter Lab
nb:
    uv run jupyter lab notebooks/

# Run linting checks (Phase 2)
lint:
    uv run ruff check .
    uv run mypy bess/ || true  # Ignore failures in Phase 1

# Format code (Phase 2)
fmt:
    uv run ruff format .

# Run tests (Phase 2)
test:
    uv run pytest tests/ --cov=bess -v || true

# Start FastAPI dev server (Phase 2)
dev-api:
    uv run uvicorn api.main:app --reload

# Start React dev server (Phase 2)
dev-front:
    cd frontend && npm run dev

# Run full pipeline notebook
pipeline:
    uv run jupyter nbconvert --to notebook --execute notebooks/06_full_pipeline.ipynb --output-dir=outputs/ || \
    uv run jupyter lab notebooks/06_full_pipeline.ipynb

# Show help
help:
    @echo "BESS Modeling Tasks (Phase 1)"
    @echo ""
    @echo "  just install      Install Python dependencies"
    @echo "  just nb           Launch Jupyter Lab"
    @echo "  just pipeline     Run full pipeline notebook"
    @echo ""
    @echo "Phase 2 tasks (will be added):"
    @echo "  just dev-api      Start FastAPI dev server"
    @echo "  just dev-front    Start React dev server"
    @echo "  just test         Run unit tests"
    @echo "  just lint         Check code style"
    @echo "  just fmt          Format code"

@default:
    just help
