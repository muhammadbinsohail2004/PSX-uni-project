# PSX Stock Analysis Platform

A powerful stock analysis tool for Pakistani Stock Exchange (PSX) stocks with flexible data import, technical analysis, and performance metrics.

## Features

### Data Management
- **CSV/Excel Import**: Copy-paste or file upload daily price data
- **Local SQLite Database**: Persistent storage of all stock data
- **Data Validation**: Automatic checks for missing dates, duplicates, anomalies

### Analysis Capabilities
**Performance Metrics**
- Total return and annualized return
- Time-weighted return (TWR)
- Maximum drawdown and recovery time
- Sharpe ratio and Sortino ratio

**Risk Metrics**
- Volatility (daily and annualized)
- Downside deviation
- Value at Risk (VaR)
- Conditional VaR (CVaR/Expected Shortfall)

**Market-Relative Metrics**
- Beta (overall and rolling)
- Alpha (CAPM)
- Correlation with KSE-100
- Tracking error and Information ratio
- Up/down capture ratios

**Technical Analysis**
- Moving averages (SMA, EMA)
- Momentum indicators (RSI, MACD)
- Volatility regimes
- Relative strength analysis

### Timeline Flexibility
- Custom date range selection
- Rolling window analysis (20/60/120/252 days)
- Regime-based filtering
- Event study capabilities

## Quick Start

### 1. Setup
```bash
python -m venv venv
venv\Scripts\activate
pip install -r requirements.txt
```

### 2. Initialize Database
```bash
python -c "from app.database.init_db import init_database; init_database()"
```

### 3. Run Frontend
```bash
streamlit run frontend/dashboard.py
```

The dashboard will open at `http://localhost:8501`

### 4. Import Data
- In the dashboard, go to "Data Import" section
- Upload CSV/Excel with columns: `date`, `close`, `high`, `low`, `open`, `volume` (optional)
- System validates and stores data

## Data Format

**CSV/Excel columns (minimum)**:
- `date` (YYYY-MM-DD)
- `close` (float)
- `high` (float)
- `low` (float)
- `open` (float)
- `volume` (integer, optional)

**Example**:
```
date,open,high,low,close,volume
2024-01-01,100.00,105.00,99.00,103.50,1000000
2024-01-02,103.50,106.00,102.00,105.00,1200000
```

## Project Structure
```
.
├── app/
│   ├── api/              # FastAPI endpoints
│   ├── analysis/         # Analysis engines
│   ├── database/         # SQLAlchemy models & ORM
│   └── models/           # Pydantic data models
├── frontend/
│   └── dashboard.py      # Streamlit app
├── data/
│   └── stocks.db         # SQLite database
├── tests/                # Unit tests
└── requirements.txt
```

## Key Modules

### Analysis Engine (`app/analysis/`)
- `technical.py` - Technical indicators
- `performance.py` - Return and performance metrics
- `risk.py` - Volatility and drawdown analysis
- `market_relative.py` - Beta, alpha, correlation
- `signals.py` - Trading signals and momentum

### Database (`app/database/`)
- `models.py` - SQLAlchemy ORM models
- `session.py` - Database session management
- `queries.py` - Optimized query functions

### API (`app/api/`)
- `routes.py` - REST endpoints for data upload, analysis
- `dependencies.py` - Shared dependencies

## Configuration

Edit `app/config.py` to customize:
- Database location
- Risk-free rate for Sharpe ratio
- Benchmark symbol (default: KSE-100)
- Analysis windows and thresholds

## Workflow

1. **Upload Data** → CSV/Excel with price history
2. **Validate** → System checks for errors
3. **Store** → Saved to SQLite
4. **Analyze** → Run any analysis on flexible timelines
5. **Visualize** → Charts, tables, export to CSV

## Extending Analysis

Add custom analyses in `app/analysis/` modules:
1. Create analysis function with signature: `analyze(df: pd.DataFrame, kwargs) -> Dict`
2. Register in `app/api/routes.py`
3. Add to Streamlit dashboard tabs

## Performance Notes
- Dashboard loads instantly for <10k rows/symbol
- Re-analyze on-demand (no pre-computation needed)
- Filter by date/symbol before analysis for speed

## Known Limitations & Future Work
- Single-stock analysis (no portfolio tracking per your requirement)
- Manual data import (auto-sync PSX API can be added later)
- Basic charting (can integrate Plotly/Altair for advanced viz)
- CAPM alpha depends on daily benchmark data accuracy

## Support
For issues or feature requests, check the issue tracker or contact the development team.
