# Premier League Database (CSE 412 Phase 3)

A local Flask + PostgreSQL web app for browsing 2024/25 Premier League player stats (from the Kaggle "English Premier League Player Stats 24/25" dataset), with insert, update and delete for players.

## Pages and routes
| URL | What it does |
|---|---|
| `/` | Top 5 players and top 5 clubs by goals |
| `/players?search=` | Search players by name (case-insensitive, partial match) with all their stats |
| `/clubs?search=` | Clubs with player count, total goals and assists |
| `/clubs/<club_id>` | One club's roster |
| `/players/add` | Add a player and basic stats (**Insert**) |
| `/players/<player_id>/edit` | Edit a player and basic stats (**Update**); the page also has a **Delete** button |

## Project structure
```
app.py            # Flask app: DB connection, routes, SQL
football_db.sql   # Full database export: tables + data (load this once)
requirements.txt
.env.example      # Copy to .env and fill in your own DB login
static/style.css
templates/
├── index.html    # home
├── players.html  # player search
├── clubs.html    # club search
├── base.html     # layout for the add/edit form
└── form.html     # add/edit player form
```

## Database
Tables (from our Phase 2 ER design):
- `club(club_id, club_name)`
- `nationality(nationality_id, country_name)`
- `player(player_id, player_name, position, club_id → club, nationality_id → nationality)`
- `player_stats(player_id → player, appearances, minutes, goals, assists, …)` – one row per player
- `goalkeeper_stats(player_id → player, saves, punches, high_claims, …)` – goalkeepers only

Percentages shown on the players page (pass %, conversion %, duel %) are calculated in SQL from the stored counts.

## Run locally

### 1. Load the database (once)
In pgAdmin: right-click **Databases → Create → Database**, name it `football_db`. Then right-click `football_db` → **Query Tool**, open `football_db.sql` (folder icon), and run it (▶).

Or from a terminal:
```powershell
createdb -U postgres football_db
psql -U postgres -d football_db -f football_db.sql
```

### 2. Create a virtual environment and install libraries
```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

### 3. Configure your database login
```powershell
Copy-Item .env.example .env
```
Edit `.env`: set `DB_NAME=football_db` and your own `DB_PASSWORD`. `.env` is git-ignored, so your password is never pushed.

### 4. Start Flask
```powershell
python app.py
```
Open http://127.0.0.1:5000

## Demo flow
1. Home page: top players and clubs (**Query**, including an aggregate).
2. Search a player, e.g. "salah" (**Query** with joins).
3. Add "Test Player" at `/players/add` (**Insert**).
4. Edit their goals (**Update**).
5. Delete them from the edit page (**Delete**).

## Notes
- All SQL uses `%s` parameters, never string concatenation, to prevent SQL injection.
- The source dataset's `shots_on_target` values look unreliable (e.g. Salah: 130 shots, 22 on target).
