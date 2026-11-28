# ⚡ Quick Reference - Start Here!

## 🚀 Launch Dashboard (Right Now!)

```powershell
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py
```

**Opens at**: `http://localhost:8501`

---

## 📊 5 Tabs - What Each Does

### 1️⃣ **Data Import** - Upload Stock Prices
- Create new stocks (symbol + name)
- Upload CSV/Excel with prices
- Delete stocks
- View data statistics

**Input Format**: CSV/Excel with columns `date, open, high, low, close, volume`

### 2️⃣ **Performance** - Profitability Metrics
- Total return % 
- Annualized return (CAGR)
- Sharpe ratio (return per unit of risk)
- Sortino ratio (downside risk focus)
- Best & worst day
- Visual price chart

### 3️⃣ **Risk** - Risk Assessment
- Volatility (annual %)
- Maximum drawdown
- Days to recover
- Value at Risk (VaR)
- Downside deviation
- Risk distribution (skewness/kurtosis)

### 4️⃣ **Market Analysis** - Compare vs Benchmark
- Beta (sensitivity vs market)
- Alpha (excess return)
- Correlation (co-movement)
- Information ratio
- Up/down capture ratios

### 5️⃣ **Technical** - Technical Indicators
- Moving averages (SMA, EMA)
- RSI (momentum, 0-100)
- MACD (trend)
- Bollinger Bands (volatility)
- Momentum & ROC

---

## 📥 How to Import Data

### **Step 1: Prepare Data**
Get CSV/Excel with:
```
date,open,high,low,close,volume
2024-01-01,100.00,105.00,99.50,103.25,1500000
2024-01-02,103.25,107.00,102.75,106.50,1800000
```

### **Step 2: Upload**
1. Open dashboard → **Data Import** tab
2. **Create Stock** (e.g., "HUBBCO")
3. Select stock from dropdown
4. Click **Upload** and select file
5. Click **Upload Prices**
6. Done!

### **Step 3: Analyze**
1. Go to **Performance**, **Risk**, or **Market** tab
2. Pick stock & date range
3. Click **Analyze**
4. See results instantly!

---

## 🎯 Common Analyses

### **"Is this stock good?"**
→ Performance tab: Check annualized return & Sharpe ratio

### **"How risky is it?"**
→ Risk tab: Check volatility & max drawdown

### **"Better than KSE-100?"**
→ Market tab: Check beta & alpha vs benchmark

### **"When to buy/sell?"**
→ Technical tab: Check RSI (< 30 = oversold, > 70 = overbought)

### **"How bad could losses get?"**
→ Risk tab: Check maximum drawdown & recovery time

---

## 📊 Metric Cheat Sheet

| Metric | Good | Bad | Use Case |
|--------|------|-----|----------|
| **Annualized Return** | >15% | <0% | Compare performance |
| **Sharpe Ratio** | >1 | <0.5 | Risk-adjusted return |
| **Volatility** | <20% | >40% | Price stability |
| **Max Drawdown** | <-20% | <-50% | Worst loss risk |
| **Beta** | 0.8-1.2 | >1.5 | Market sensitivity |
| **Alpha** | >0% | <0% | Outperformance |
| **RSI** | 30-70 | <20 or >80 | Momentum (technical) |

---

## ⌨️ Keyboard Shortcuts

| Shortcut | Action |
|----------|--------|
| `Ctrl+C` | Stop dashboard (in terminal) |
| `R` | Rerun (in Streamlit) |
| `C` | Clear cache |

---

## 🔧 Other Commands

```powershell
# Activate environment (optional)
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\Activate.ps1

# Start dashboard
streamlit run frontend/dashboard.py

# Start API server
python main.py

# Check installed packages
pip list

# Update a package
pip install pandas --upgrade

# Deactivate environment
deactivate
```

---

## ❓ FAQ

**Q: Where's my data stored?**  
A: In `C:\Users\ABC\Desktop\finance analysis\data\stocks.db` (SQLite - local only)

**Q: Can I use copy-pasted data?**  
A: Yes! Copy from investor.com → paste to Excel → save as CSV → upload

**Q: What if I upload wrong data?**  
A: Delete stock in Data Import tab and re-upload

**Q: Can I analyze multiple stocks together?**  
A: Yes! Upload each separately, then use Market tab to compare

**Q: What if I want daily automatic prices?**  
A: Currently manual upload. Auto-sync can be added.

**Q: Is my data safe?**  
A: Yes! Everything local, never uploaded anywhere

**Q: Can I export results?**  
A: Export directly from dashboard or use API for JSON

---

## 🎓 Learn by Example

### **Example 1: Analyze HUBBCO**
1. Prepare CSV with HUBBCO prices (2023-2024)
2. Upload via Data Import
3. Performance tab → check CAGR
4. Risk tab → check max drawdown
5. Market tab → compare vs KSE-100

### **Example 2: Find Best Entry**
1. Upload stock prices
2. Technical tab → check RSI & MACD
3. If RSI < 30 → oversold (good buy?)
4. If MACD turning up → momentum building

### **Example 3: Assess Risk**
1. Upload stock prices
2. Risk tab → note max drawdown % and recovery days
3. If drawdown > 30% and recovery > 6 months → risky
4. Adjust position size accordingly

---

## 🚨 Troubleshooting

| Error | Fix |
|-------|-----|
| "ModuleNotFoundError" | Restart with: `.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py` |
| "No price data for period" | Check dates - need prices for selected date range |
| "Stock already exists" | Delete it first, then recreate |
| "Connection refused" | Port 8501 in use - try: `streamlit run ... -- server.port 8502` |
| " Streamlit not found" | Use full venv path: `.\venv\Scripts\python.exe -m streamlit...` |

---

## 📞 Need Help?

1. Check **SETUP.md** for detailed configuration
2. Check **README.md** for technical details
3. Check **QUICKSTART.md** for user guide
4. Review error messages in terminal
5. Verify CSV format (date, OHLC columns)

---

## 🎉 You're Ready!

```powershell
cd "C:\Users\ABC\Desktop\finance analysis"
.\venv\Scripts\python.exe -m streamlit run frontend/dashboard.py
```

**Then:**
1. Upload stock data
2. Pick date range
3. Click Analyze
4. See results instantly

Happy analyzing! 📈
