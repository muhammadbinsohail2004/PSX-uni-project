# PSX Financial Dashboard

Full-stack dashboard for Pakistan Stock Exchange data: FastAPI backend, React front end, SQLite/MySQL via SQLAlchemy.

## Quick start

### Backend

```powershell
cd C:\Users\ABC\Desktop\psx_project
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

API docs: http://127.0.0.1:8000/docs

### Front end

```powershell
cd frontend
npm install
copy .env.example .env
npm run dev
```

Open http://127.0.0.1:5173

Set `VITE_API_URL=http://localhost:8000` in `frontend/.env`, or leave it unset and use the Vite dev proxy (same paths as the API).

### Start everything with one click on Windows

The repository includes [`start_psx_dashboard.bat`](./start_psx_dashboard.bat), which starts XAMPP, the FastAPI backend, the Vite frontend, and then opens the dashboard in your browser.

Before using it:

1. Make sure XAMPP is installed in `C:\xampp`. If it is installed elsewhere, open the batch file and change the `XAMPP_DIR` default near the top.
2. Confirm that `.venv` and `frontend/node_modules` have been set up using the commands above.
3. Double-click `start_psx_dashboard.bat`.

To create a desktop icon, right-click the batch file, choose **Show more options → Send to → Desktop (create shortcut)**. You can rename the shortcut to **PSX Financial Dashboard**. Keep the backend and frontend command windows open while using the dashboard; closing either one stops that part of the application.

### Data loaders

Nothing scrapes on page load. In the UI, open **Data** and run **EOD loader** or **Historical loader**, or call:

- `POST /admin/run/eod`
- `POST /admin/run/historical`
- `GET /admin/status`

Market watch, index boxes, and intraday series refresh every 10 minutes in the UI.

## Layout

| Path | Purpose |
|------|---------|
| `app/main.py` | REST API |
| `app/admin_jobs.py` | Background loader jobs for the Data panel |
| `app/scraper/psx_scraper.py` | PSX scraping (import-safe; test block under `__main__`) |
| `app/loader/load_data.py` | Persist symbols, EOD, historical, market watch |
| `app/analytics/` | Top performers, series helpers |
| `frontend/` | React + TypeScript + Vite dashboard (`FRONTEND_PLAN.txt`) |

## Database

Run table creation once if needed:

```powershell
python -m app.database.create_tables
```
