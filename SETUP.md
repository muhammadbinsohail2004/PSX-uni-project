# PSX Stock Analysis Platform - Setup Complete ✅

## Project Status
**Status**: ✅ **READY TO USE**  
**Python**: 3.12.10  
**Environment**: Virtual Environment (venv)  
**Database**: SQLite (Local)  
**All dependencies**: Installed and verified  

---

## 🚀 Quick Start (30 seconds)

### Open Terminal and Run:

```powershell
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py
```

That's it! The dashboard opens at `http://localhost:8501`

---

## 📊 What You Can Do Now

### 1\. Import Stock Data
- Upload CSV/Excel files with daily prices
- Copy-paste from investor.com then upload
- Format: date, open, high, low, close, volume

### 2. Run 30+ Analyses
**Performance Metrics:**
- Total & annualized returns
- Sharpe & Sortino ratios
- Best/worst days, recovery time

**Risk Analysis:**
- Volatility, drawdown, VaR
- Risk-adjusted metrics
- Downside deviation

**Market Comparison:**
- Beta & Alpha vs benchmark
- Correlation analysis
- Up/down capture ratios

**Technical Indicators:**
- 10+ indicators (RSI, MACD, Bollinger Bands)
- Moving averages
- Momentum & volatility

### 3. Flexible Timelines
- Any date range you choose
- Rolling windows (20/60/120/252 days)
- Regime-based filtering

---

## 📁 Project Structure

```
C:\Users\ABC\Desktop\finance analysis\
├── app/                          # Python backend
│   ├── api/                     # FastAPI endpoints
│   ├── analysis/                # 30+ analysis functions
│   ├── database/                # SQLAlchemy ORM & SQLite
│   ├── models/                  # Data schemas
│   ├── utils/                   # Data ingestion
│   └── config.py               # Configuration
├── frontend/
│   └── dashboard.py            # Streamlit app
├── data/
│   └── stocks.db               # SQLite database
├── venv/                        # Python environment
├── main.py                      # API server entry
├── requirements.txt            # Dependencies  
├── README.md                   # Full documentation
├── QUICKSTART.md              # User guide
└── SETUP.md                   # This file
```

---

## 💻 Running the Application

### **Option 1: Dashboard (Recommended for Analysis)**
```powershell
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py
```
- Opens at `http://localhost:8501`
- Interactive UI for all analysis
- No coding required

### **Option 2: API Server (For Integration)**
```powershell
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\python.exe main.py
```
- Runs at `http://localhost:8000`
- REST API for programmatic access
- Docs at `http://localhost:8000/docs`

### **Option 3: Python Scripts (Advanced)**
```powershell
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\python.exe
```
Then in Python:
```python
from app.database.session import get_session
from app.database import queries
from app.analysis import performance, risk, market_relative

# Load data
db = get_session()
stock = queries.get_stock_by_symbol(db, "HUBBCO")
prices = queries.get_daily_prices(db, stock.id)

# Run analysis
metrics = performance.calculate_return_statistics(prices['close'])
print(metrics)
```

---

## 📥 Importing Data - Step by Step

### **Method 1: From CSV File**
1. Prepare CSV or Excel with columns:
   - `date` (YYYY-MM-DD)
   - `open`, `high`, `low`, `close` (prices)
   - `volume` (optional)

2. Open dashboard
3. Go to **"📤 Data Import"** tab
4. **Create Stock** (e.g., "HUBBCO")
5. **Upload** CSV/Excel file
6. Done!

### **Method 2: Copy-Paste from investor.com**
1. Go to investor.com → stock page → price history
2. Select & copy the price table
3. Paste into Excel/GSheets
4. Save as CSV
5. Upload via dashboard

### **Method 3: API Upload**
```bash
curl -X POST http://localhost:8000/api/stocks/HUBBCO/upload \
  -F "file=@prices.csv"
```

---

## 🔍 Using the Dashboard

### Start Dashboard
```powershell
.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py
```

### 5 Main Tabs

**1️⃣ Data Import**
- Add stocks
- Upload prices
- Manage data

**2️⃣ Performance**  
- Returns & CAGR
- Sharpe/Sortino ratios
- Price chart

**3️⃣ Risk**
- Volatility & drawdown
- VaR & CVaR
- Recovery metrics

**4️⃣ Market Analysis**
- Beta & Alpha
- Correlation
- Capture ratios

**5️⃣ Technical**
- RSI, MACD
- Bollinger Bands
- Moving averages

---

## 📊 Analysis Features In Detail

### Performance Metrics Available
```
Total Return          | Simple return from start to end
Annualized Return     | CAGR
Sharpe Ratio          | Risk-adjusted return (excess / volatility)
Sortino Ratio         | Downside risk-adjusted return
Calmar Ratio          | Return / max drawdown
Best Day / Worst Day  | Extreme daily moves
```

### Risk Metrics Available
```
Volatility            | Annualized standard deviation
Downside Deviation    | Volatility of negative returns
Max Drawdown          | Peak-to-trough decline %
Recovery Time         | Days to recover from drawdown
VaR (95%)            | Value at risk
CVaR (95%)           | Conditional VaR (expected shortfall)
Skewness/Kurtosis    | Return distribution shape
```

### Market-Relative Metrics
```
Beta                  | Sensitivity to benchmark
Alpha                 | Excess return vs CAPM
Correlation           | Co-movement with benchmark
Tracking Error        | Std dev of excess returns
Information Ratio     | Excess return / tracking error
Up/Down Capture       | Performance in up/down markets
```

### Technical Indicators  
```
SMA (20, 50, 200)     | Simple moving averages
EMA (12, 26)          | Exponential moving averages
RSI (14)              | Relative strength index (0-100)
MACD                  | Moving average convergence divergence
Bollinger Bands       | Volatility bands around SMA
ATR                   | Average true range (volatility)
OBV                   | On-balance volume
Momentum / ROC        | Rate of change indicators
```

---

##⚙️ Configuration

### Edit Settings in `app/config.py`
```python
RISK_FREE_RATE = 0.05              # For Sharpe ratio
BENCHMARK_SYMBOL = "KSE-100"       # Default benchmark
TRADING_DAYS_PER_YEAR = 252        # Market days
DATABASE_PATH = data/stocks.db   # DB location
MAX_UPLOAD_SIZE_MB = 50            # Upload limit
```

---

## 🐛 Troubleshooting

| Problem | Solution |
|---------|----------|
| "Streamlit not found" | Use: `.\venv\Scripts\python.exe -m streamlit run...` |
| "No price data" | Check date range has uploaded data |
| "Stock already exists" | Delete via dashboard first |
| "Module not found" | Rerun: `.\venv\Scripts\pip.exe install -r requirements.txt` |
| Port 8501 in use | Close other Streamlit apps or use: `streamlit run -- server.port 8502` |

---

## 📚 API Endpoints (If Using API Server)

### Stocks
```
POST   /api/stocks                    # Create stock
GET    /api/stocks                    # List all
GET    /api/stocks/{symbol}           # Get details
POST   /api/stocks/{symbol}/upload    # Upload prices
DELETE /api/stocks/{symbol}           # Delete
```

### Analysis
```
POST   /api/analysis/performance       # Performance metrics
POST   /api/analysis/risk              # Risk metrics
POST   /api/analysis/market-relative   # Beta, alpha, correlation
POST   /api/analysis/technical         # Technical indicators
```

### Health
```
GET    /api/health                     # System status
```

---

## 🎯 Next Steps

1. **Load your first stock**
   - Copy prices from investor.com
   - Upload via dashboard

2. **Compare against KSE-100**
   - Add KSE-100 as benchmark
   - Use Market Analysis tab

3. **Deep dive on one stock**
   - Run all 5 analysis types
   - Identify patterns

4. **Export results**
   - Dashboards support export
   - API returns JSON

---

## 🔧 For Developers

### Run in Development Mode
```powershell
# Reload on file changes
streamlit run frontend/dashboard.py --logger.level=debug

# API with hot reload
.\venv\Scripts\uvicorn.exe app.api.routes:app --reload
```

### Run Tests
```powershell
.\venv\Scripts\pytest.exe tests/
```

### Add New Analysis
1. Create function in `app/analysis/`
2. Add API endpoint in `app/api/routes.py`
3. Add tab in `frontend/dashboard.py`
4. Restart app

---

## 📋 Common Commands

```powershell
# Activate venv
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\Activate.ps1

# Install/update packages
.\venv\Scripts\pip.exe install pandas --upgrade

# Run dashboard
.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py

# Run API
.\venv\Scripts\python.exe main.py

# Initialize clean database
.\venv\Scripts\python.exe -c "from app.database.session import init_database; init_database()"

# Check installed packages
.\venv\Scripts\pip.exe list

# Deactivate venv
deactivate
```

---

##

 ✨ Key Features Summary

✅ **Offline**: All data local, no cloud dependency  
✅ **Flexible**: Any date range, timeline, metric  
✅ **Fast**: Analysis runs in seconds  
✅ **Comprehensive**: 30+ metrics across 4 categories  
✅ **User-Friendly**: No coding required for dashboard  
✅ **Extensible**: Easy to add new analyses  
✅ **Data Privacy**: Your data never leaves your computer  

---

## 📞 Support

- **Dashboard Issues**: Check terminal for error messages
- **Data Format**: Ensure CSV has date, OHLC columns
- **Performance Slow**: Reduce date range or check system resources
- **Import Errors**: Verify file encoding is UTF-8

---

## 🎓 Learning Resources

**Inside the app:**
- README.md - Full technical documentation
- QUICKSTART.md - User guide
- SETUP.md - This setup guide (you are here!)

**In your code:**
- `app/analysis/` - See how each metric is calculated  
- `app/api/routes.py` - All API endpoints
- `frontend/dashboard.py` - Streamlit app structure

---

## 📝 Summary

Your PSX Stock Analysis Platform is **fully operational**. 

**To start:**
```powershell
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py
```

**Then:**
1. Create stocks
2. Upload price data
3. Run any analysis
4. Explore results with flexible timelines

Happy analyzing! 📈
