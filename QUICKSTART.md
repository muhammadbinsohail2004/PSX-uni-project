# Getting Started with PSX Stock Analysis Platform

## Quick Start (2 minutes)

### 1. Install Dependencies
Already done! Dependencies are installed.

### 2. Start the Dashboard
Open a terminal and run:

```bash
cd "C:\Users\ABC\Desktop\finance analysis"
streamlit run frontend/dashboard.py
```

The dashboard opens at `http://localhost:8501`

---

## Using the Platform

### Step 1: Add a Stock
1. Go to the **"📤 Data Import"** tab
2. Enter stock symbol (e.g., `HUBBCO`, `ENGRO`)
3. Click **"Create Stock"**

### Step 2: Import Price Data
1. Prepare CSV or Excel file with columns:
   - `date` (YYYY-MM-DD format)
   - `open` (opening price)
   - `high` (high price)
   - `low` (low price)
   - `close` (closing price)
   - `volume` (optional, trading volume)

2. In dashboard, select stock from dropdown
3. Upload the file
4. Click **"Upload Prices"**

**Example CSV format:**
```
date,open,high,low,close,volume
2024-01-01,100.00,105.50,99.50,103.25,1500000
2024-01-02,103.25,107.00,102.75,106.50,1800000
2024-01-03,106.50,108.00,105.00,107.25,1600000
```

### Step 3: Run Analysis

**📈 Performance Tab:**
- Total return and annualized return
- Sharpe ratio and Sortino ratio
- Best/worst days
- Visual chart of price movement

**⚠️ Risk Tab:**
- Volatility (annual and daily)
- Maximum drawdown analysis
- Recovery time
- Value at Risk (VaR)
- Downside deviation

**📊 Market Analysis Tab:**
- Compare vs benchmark (e.g., KSE-100)
- Beta (market sensitivity)
- Alpha (excess return)
- Correlation analysis
- Information ratio

**🔧 Technical Tab:**
- Moving averages (SMA 20/50/200, EMA 12/26)
- RSI, MACD, Bollinger Bands
- Momentum indicators

---

## Advanced: Using the API Directly

Start API server:
```bash
python main.py
```

API runs at `http://localhost:8000`

### Example API Calls

**Create a stock:**
```python
curl -X POST http://localhost:8000/api/stocks \
  -H "Content-Type: application/json" \
  -d '{"symbol":"HUBBCO","name":"Hubco"}'
```

**List all stocks:**
```python
curl http://localhost:8000/api/stocks
```

**Analyze performance:**
```python
curl -X POST http://localhost:8000/api/analysis/performance \
  -H "Content-Type: application/json" \
  -d '{
    "symbol":"HUBBCO",
    "start_date":"2023-01-01",
    "end_date":"2024-01-01"
  }'
```

---

## Data Format Examples

### Excel/CSV Requirements
- **Required columns**: date, open, high, low, close
- **Optional columns**: volume
- **Date format**: YYYY-MM-DD
- **No headers needed if columns are in order**

### Copy-Paste from Investor.com
If copying from a website:
1. Select prices table
2. Copy to clipboard
3. Paste into Excel
4. Save as CSV
5. Upload via dashboard

---

## Troubleshooting

| Issue | Solution |
|-------|----------|
| "Stock already exists" | Delete stock first in Data Import tab |
| "No price data for period" | Check dates; ensure prices uploaded for that date range |
| "Insufficient data" | Need at least 2 prices for analysis |
| Dashboard won't load | Run: `streamlit run frontend/dashboard.py` |
| API errors | Ensure database is initialized: `python -c "from app.database.session import init_database; init_database()"` |

---

## Key Features

✅ **Flexible Timelines** - Choose any date range for analysis  
✅ **OHLCV Support** - Full open/high/low/close/volume support  
✅ **Multiple Metrics** - 30+ technical & fundamental metrics  
✅ **Risk Analysis** - Drawdown, VaR, deviation metrics  
✅ **Benchmarking** - Compare vs KSE-100 or any stock  
✅ **Technical Indicators** - RSI, MACD, Bollinger Bands, etc.  
✅ **Export Ready** - All data can be exported for further analysis  

---

## Next Steps

1. **Load your first stock** - Copy-paste data from investor.com
2. **Compare multiple stocks** - Upload KSE-100 for benchmarking
3. **Deep dive analysis** - Use technical tab for detailed chart analysis
4. **Automate data import** - (Future) Add scheduled daily price fetches

---

## System Architecture

```
Frontend (Streamlit)
    ↓
API (FastAPI) - REST endpoints
    ↓
Analysis Engine - pandas, numpy, scipy
    ↓
Database (SQLite)
    ↓
Data Files
```

All local. No cloud dependency. Your data stays private.

---

## Support

- Check logs in terminal
- Verify CSV format is correct
- Ensure date ranges have data

For issues, check the README.md or open an issue.
