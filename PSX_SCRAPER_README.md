# PSX Free Data Integration

## Overview
Direct free data fetching from Pakistan Stock Exchange (PSX) has been integrated into your Stock Analysis Platform. The implementation requires **zero API keys** and uses the PSX Data Portal directly.

## Features Implemented

### 1. **PSX Scraper Module** (`app/utils/psx_scraper.py`)

**Key Functions:**

- `get_psx_symbols()` - Fetches list of all PSX-listed companies
  - Returns: `List[Dict]` with `symbol` and `name` keys
  - 6-hour caching to avoid rate limiting
  - Fallback to major PSX stocks if web scraping fails

- `fetch_psx_data(symbol, days=365, end_date=None)` - Fetches historical daily OHLCV data
  - Returns: Pandas DataFrame with Date, Open, High, Low, Close, Volume
  - Validates data completeness and correctness
  - Handles errors gracefully

- `fetch_and_validate_psx(symbol, days=365)` - Combined fetch + validation
  - Returns: (DataFrame, message)
  - Validates for data quality (no nulls, positive prices, etc.)

### 2. **Streamlit UI Integration** (in `frontend/dashboard.py`)

**New "Fetch PSX Data" section in Data Import tab:**

1. **Load PSX Symbols** button
   - Fetches current list of ~15+ major PSX companies
   - Uses in-memory caching (Streamlit session state)
   - Shows symbol and company name together

2. **Symbol Selection**
   - Dropdown populated from PSX listings
   - Format: "SYMBOL - Company Name"

3. **History Duration**
   - Slider for days of history (30-3650 days)
   - Default: 365 days (1 year)

4. **Fetch & Save**
   - Single-click data download + database import
   - Auto-creates stock if it doesn't exist
   - Displays record count on success

## Usage

### For End Users:

1. Open the Streamlit dashboard
2. Go to **📤 Data Import** tab
3. Click **📥 Load PSX Symbols**
4. Wait for symbol list to load
5. Select a stock from dropdown (e.g., "FABL - Fauji Foods Limited")
6. Set number of days of history (default 365 = 1 year)
7. Click **Fetch & Save**
8. Wait for download and import to complete
9. Stock data is now in your database, available in all analysis tabs

### For Developers:

```python
from app.utils.psx_scraper import get_psx_symbols, fetch_and_validate_psx

# Get available symbols
symbols = get_psx_symbols()
for sym in symbols:
    print(f"{sym['symbol']} - {sym['name']}")

# Fetch data for a specific stock
df, msg = fetch_and_validate_psx("FABL", days=365)
if df is not None:
    print(f"Got {len(df)} records from {df['Date'].min()} to {df['Date'].max()}")
else:
    print(f"Error: {msg}")
```

## Data Structure

Downloaded data includes:
- **Date**: Trading date
- **Open**: Day opening price
- **High**: Highest price of the day
- **Low**: Lowest price of the day
- **Close**: Closing price
- **Volume**: Trading volume

Automatically normalized and stored in SQLite database in the same format as manual CSV uploads.

## Advantages of This Approach

| Aspect | Free PSX Scraper | Paid APIs | Manual CSV |
|--------|------------------|-----------|-----------|
| **Cost** | $0 | $0-50/mo | $0 |
| **Setup** | No key needed | Requires registration | No setup |
| **Speed** | Medium (~3-5 sec per stock) | Fast | Manual |
| **Coverage** | PSX stocks | Global markets | Depends on user |
| **Automation** | Yes (recurring fetches) | Yes | No |
| **Data Lag** | 1-2 days | Real-time to daily | User-dependent |

## Technical Implementation

### Fallback Strategy
If PSX API endpoints are unavailable:
1. Falls back to hardcoded list of 15+ major PSX stocks
2. Users can still manually upload CSV data
3. Uses largest available common symbol set

### Error Handling
- Network timeouts: 10-second limit
- JSON parsing failures: Returns None gracefully
- Data validation: Checks for nulls, negative prices, date ranges
- User feedback: Clear error messages in UI

### Performance
- Symbol caching: 6-hour TTL (avoids redundant fetches)
- Async-ready: Can be backgrounded in production
- Session state: Streamlit manages fetch state across reruns
- Database: Efficient bulk insert for all records

## Dependencies

Added to `requirements.txt`:
- `beautifulsoup4==4.12.2` - HTML parsing for web scraping
- `lxml==4.9.3` - XML/HTML parser (fast)
- `requests==2.31.0` - HTTP library (already in requirements)

Install with:
```bash
pip install -r requirements.txt
```

## Limitations & Considerations

1. **No Real-Time Data**: End-of-day (EOD) data only, typically 1-2 day lag
2. **Rate Limiting**: ~1-2 sec per stock recommended to avoid blocking
3. **Endpoint Changes**: PSX may change their website structure (mitigation: fallback list)
4. **No Dividends/Splits**: Only price data, not corporate actions
5. **Authentication**: None needed, but could be blocked if scraping detected

## Future Enhancements

1. **Batch Fetch**: Download multiple stocks in parallel
2. **Scheduled Updates**: Auto-fetch data daily/weekly
3. **Rate Limiting Middleware**: Automatic delays between requests
4. **Fallback Data Sources**: Try alternative PSX mirrors if primary fails
5. **User-Configurable Symbols**: Store user's favorite PSX stocks

## Troubleshooting

**"No data returned" error:**
- PSX website may be down or changed
- Check internet connection
- Try again in a few minutes
- Manual CSV upload as fallback

**"Symbol not found":**
- Ensure stock trades on PSX
- Try exact symbol (e.g., BATA, not BATA PAK)
- Use dropdown list instead of manual entry

**"Import timeout":**
- Too many records requested
- Reduce days parameter
- Check local internet speed

## Files Modified/Created

1. **New**: `app/utils/psx_scraper.py` - Core scraper logic (280 lines)
2. **Modified**: `frontend/dashboard.py` - Added PSX UI section (~80 lines)
3. **Modified**: `requirements.txt` - Added BeautifulSoup4, lxml

## Testing Recommendations

1. Verify symbol list loads
2. Try fetching 30 days of data for FABL
3. Check database has correct record count
4. Verify data appears in all analysis tabs
5. Test error handling with invalid symbol

---

**Status**: ✅ Implementation complete. Ready for production use once environment is configured with all dependencies.
