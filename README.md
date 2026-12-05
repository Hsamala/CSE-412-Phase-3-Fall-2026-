# Steam Database Manager

A small local Flask + PostgreSQL web application for demonstrating database CRUD operations: **query/search, insert, update, and delete**.

## Features
- Search/query games by name
- Insert a new game
- Update an existing game
- Delete a game
- Simple local web interface
- PostgreSQL connection configured through `.env`

## Project structure
```
flask_database_app/
├── app.py
├── schema.sql
├── requirements.txt
├── .env.example
├── .gitignore
├── static/
│   └── style.css
└── templates/
    ├── base.html
    ├── index.html
    └── form.html
```

## Run locally

### 1. Create and activate a virtual environment
macOS/Linux:
```bash
python3 -m venv .venv
source .venv/bin/activate
```

Windows PowerShell:
```powershell
py -m venv .venv
.\.venv\Scripts\Activate.ps1
```

### 2. Install libraries
```bash
pip install -r requirements.txt
```

### 3. Create the PostgreSQL database
```sql
CREATE DATABASE steam_db;
```
Then run `schema.sql` in that database using pgAdmin or:
```bash
psql -d steam_db -f schema.sql
```

If your Phase 2 database already contains `steam_games`, do **not** recreate it. Instead, make sure the column names used in `app.py` match your existing schema.

### 4. Configure environment variables
Copy the example file:
```bash
cp .env.example .env
```
Edit `.env` with your PostgreSQL username/password/database name.

### 5. Start Flask
```bash
python app.py
```
Open `http://127.0.0.1:5000` in your browser.

## Demo flow
1. Show the table loading from PostgreSQL (**Query**).
2. Search for a game (**Query**).
3. Add a test game (**Insert**).
4. Edit its name, price, or ratings (**Update**).
5. Delete the test game (**Delete**).

## Adapting this to your Phase 2 schema
The app currently expects:
- `steam_games.appid`
- `steam_games.name`
- `steam_games.price`
- `steam_games.positive_ratings`
- `steam_games.negative_ratings`

If your actual table/column names differ, update the SQL statements in `app.py`. Keep parameter placeholders (`%s`) instead of concatenating user input into SQL.
