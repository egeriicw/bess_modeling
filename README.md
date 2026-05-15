# BESS Modeling & Web Interface

Battery Energy Storage System (BESS) financial modeling with investor-grade outputs. Full-stack application spanning Jupyter notebooks (Phase 1), Python package + FastAPI (Phase 2), and hosted platform (Phase 3).

**Status**: Phase 1 (Notebooks) — Proof-of-concept validation in progress

---

## Phase 1: Jupyter Notebooks (Weeks 1–4)

Six validated notebooks that prove out the analytics pipeline end-to-end:

| Notebook | Focus | Key Output |
|----------|-------|-----------|
| `00_data_exploration.ipynb` | PJM LMP + RegD signals | Validated hourly market data |
| `01_bess_system_setup.ipynb` | Battery parameters & degradation | BessSystem config + capacity curves |
| `02_dispatch_heuristic.ipynb` | Rule-based dispatch | Hourly charge/discharge/SOC |
| `03_revenue_streams.ipynb` | Four revenue streams (arb, RegD, RPM, BTM) | Annual revenue breakdown |
| `04_financial_model.ipynb` | NPV/IRR/payback waterfall | Cash flow + financial metrics |
| `05_sensitivity_analysis.ipynb` | Tornado + Monte Carlo | Parameter sensitivity analysis |
| `06_full_pipeline.ipynb` | End-to-end validation | Signed-off IRR (target: 12–25%) |

### Quick Start

```bash
# Install Python dependencies
uv sync

# Launch Jupyter Lab
just nb

# Run full pipeline notebook (proof-of-concept)
just pipeline
```

### Financial Validation Targets

- **IRR**: 12–25% (typical grid-scale BESS)
- **Payback**: 5–12 years
- **LCOE**: $50–100/MWh
- All four revenue streams positive/sensible

---

## Revenue Streams

1. **Energy Arbitrage**: Buy LMP lows, sell LMP highs
2. **Ancillary Services (RegD)**: Frequency regulation capacity payments
3. **Capacity Market (RPM)**: Reliability Pricing Model payments (PJM)
4. **Behind-the-Meter (BTM)**: Demand charge reduction, TOU arbitrage, solar integration

---

## Tech Stack (Phase 1)

| Tool | Purpose |
|------|---------|
| **Python 3.12** | Core language |
| **uv** | Package manager (fast, reproducible) |
| **pandas, numpy** | Data analysis |
| **numpy-financial** | NPV/IRR calculations |
| **Jupyter/JupyterLab** | Interactive notebooks |
| **Plotly** | Interactive visualizations |

### Phase 2 Additions (weeks 5–14)

- **FastAPI + uvicorn** — REST API
- **React + Vite + TailwindCSS** — Web UI (6-page wizard)
- **pytest + mypy + ruff** — Testing & linting
- **PuLP** — Linear programming optimizer (LP dispatch)
- **SQLite + SQLAlchemy** — Data persistence

### Phase 3 Additions (post-week 14)

- **fastapi-users** — Authentication
- **Docker Compose** — Containerized deployment
- **nginx** — Reverse proxy

---

## Project Structure

```
bess_modeling/
├── README.md                    # This file
├── pyproject.toml              # uv-managed dependencies
├── .python-version             # Python 3.12
├── Justfile                    # Task runner
├── .env.example                # API key template
│
└── notebooks/                  # Phase 1: Jupyter notebooks
    ├── 00_data_exploration.ipynb
    ├── 01_bess_system_setup.ipynb
    ├── 02_dispatch_heuristic.ipynb
    ├── 03_revenue_streams.ipynb
    ├── 04_financial_model.ipynb
    ├── 05_sensitivity_analysis.ipynb
    └── 06_full_pipeline.ipynb

# Phase 2 will add:
# ├── bess/                   # Python package
# ├── api/                    # FastAPI application
# ├── frontend/               # React app
# ├── tests/                  # Unit tests
# └── .pre-commit-config.yaml # Git hooks
```

---

## Validation Checklist

Phase 1 is complete when:
- [ ] All 6 notebooks run end-to-end without errors
- [ ] Notebook 06 produces signed-off NPV/IRR in 12–25% range
- [ ] All revenue streams validated (arb ≥ 0, ancillary sensible, capacity positive, BTM reasonable)
- [ ] Sensitivity analysis shows MC convergence and tornado drivers identified
- [ ] SOC never exits bounds (10–90%); no simultaneous charge+discharge

---

## Next Steps: Phase 2

Once Phase 1 is signed off:

1. Scaffold `bess/` Python package (refactor notebook code)
2. Build FastAPI routers (1 per revenue stream + orchestration)
3. Implement React wizard UI (6 sequential pages)
4. Add LP optimizer (PuLP) as pluggable dispatch alternative
5. Implement unit tests (≥80% coverage on `bess/` and `api/`)

---

## Questions?

See the plan at `/root/.claude/plans/here-is-a-draft-iterative-jellyfish.md` for full implementation strategy.
