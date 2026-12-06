import os
from contextlib import contextmanager

from flask import Flask, render_template, request, redirect, url_for, flash
from dotenv import load_dotenv
import psycopg2
from psycopg2.extras import RealDictCursor

load_dotenv()
app = Flask(__name__)
app.secret_key = os.getenv("SECRET_KEY", "dev-secret-key")
# Show empty database values (NULL -> None) as a dash instead of the word "None".
app.jinja_env.finalize = lambda value: "–" if value is None else value


# ---------------------------------------------------------------------------
# Database helpers
# ---------------------------------------------------------------------------

@contextmanager
def get_cursor():
    """Open a connection, yield a dict cursor, commit on success, always close."""
    conn = psycopg2.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=os.getenv("DB_PORT", "5432"),
        dbname=os.getenv("DB_NAME", "football_db"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD", ""),
        cursor_factory=RealDictCursor,
    )
    try:
        with conn:  # commits on success, rolls back on exception
            with conn.cursor() as cur:
                yield cur
    finally:
        conn.close()


def query(sql, params=None, one=False):
    with get_cursor() as cur:
        cur.execute(sql, params)
        return cur.fetchone() if one else cur.fetchall()


def to_int(value):
    """Form value -> int, treating blanks as 0."""
    return int(value) if value not in (None, "") else 0


# Full player row: player info + club + nationality + all stats.
# goalkeeper_stats is selected first so any column that also exists in
# player_stats (e.g. clean_sheets) takes the player_stats value.
PLAYER_DETAIL_SQL = """
    SELECT gk.*, ps.*,
           p.player_id, p.player_name, p.position,
           c.club_name, n.country_name,
           -- Percentages aren't stored; derive them from the counts.
           ROUND(100.0 * ps.goals             / NULLIF(ps.shots, 0))         || '%%' AS conversion_pct,
           ROUND(100.0 * ps.successful_passes / NULLIF(ps.passes, 0))        || '%%' AS passes_pct,
           ROUND(100.0 * ps.successful_crosses / NULLIF(ps.crosses, 0))      || '%%' AS crosses_pct,
           ROUND(100.0 * ps.successful_fthird_passes / NULLIF(ps.fthird_passes, 0)) || '%%' AS fthird_passes_pct,
           ROUND(100.0 * ps.gduels_won        / NULLIF(ps.ground_duels, 0))  || '%%' AS gduels_pct,
           ROUND(100.0 * ps.aduels_won        / NULLIF(ps.aerial_duels, 0))  || '%%' AS aduels_pct
    FROM player p
    LEFT JOIN club c             ON p.club_id = c.club_id
    LEFT JOIN nationality n      ON p.nationality_id = n.nationality_id
    LEFT JOIN player_stats ps    ON p.player_id = ps.player_id
    LEFT JOIN goalkeeper_stats gk ON p.player_id = gk.player_id
"""


# ---------------------------------------------------------------------------
# Pages
# ---------------------------------------------------------------------------

@app.route("/")
def home():
    top_players, top_clubs = [], []
    try:
        # Phase 2 SELECT Query 1: top scorers
        top_players = query(
            """SELECT p.player_name, c.club_name, ps.goals, ps.assists
               FROM player p
               JOIN player_stats ps ON p.player_id = ps.player_id
               JOIN club c          ON p.club_id = c.club_id
               ORDER BY ps.goals DESC NULLS LAST, ps.assists DESC NULLS LAST
               LIMIT 5"""
        )
        # Phase 2 SELECT Query 2: goals aggregated per club
        top_clubs = query(
            """SELECT c.club_name, SUM(ps.goals) AS total_club_goals
               FROM club c
               JOIN player p        ON c.club_id = p.club_id
               JOIN player_stats ps ON p.player_id = ps.player_id
               GROUP BY c.club_name
               ORDER BY total_club_goals DESC NULLS LAST
               LIMIT 5"""
        )
    except psycopg2.Error as exc:
        flash(f"Database error: {exc}", "error")
    return render_template("index.html", top_players=top_players, top_clubs=top_clubs)


@app.route("/players")
def players():
    search = request.args.get("search", "").strip()
    gk_search = request.args.get("goalkeeper_search", "").strip()
    results, goalkeepers = [], []
    try:
        if search:
            results = query(
                PLAYER_DETAIL_SQL
                + " WHERE p.player_name ILIKE %s ORDER BY p.player_name LIMIT 100",
                (f"%{search}%",),
            )
        if gk_search:
            # Only players who have a goalkeeper_stats row.
            goalkeepers = query(
                """SELECT p.player_id, p.player_name, c.club_name, n.country_name, gk.*,
                          ROUND(100.0 * gk.saves / NULLIF(gk.saves + ps.goals_conceded, 0)) || '%%'
                              AS saves_pct
                   FROM goalkeeper_stats gk
                   JOIN player p             ON gk.player_id = p.player_id
                   LEFT JOIN player_stats ps ON p.player_id = ps.player_id
                   LEFT JOIN club c          ON p.club_id = c.club_id
                   LEFT JOIN nationality n   ON p.nationality_id = n.nationality_id
                   WHERE p.player_name ILIKE %s
                   ORDER BY p.player_name
                   LIMIT 100""",
                (f"%{gk_search}%",),
            )
    except psycopg2.Error as exc:
        flash(f"Database error: {exc}", "error")
    return render_template("players.html", players=results, goalkeepers=goalkeepers,
                           search=search, goalkeeper_search=gk_search)


@app.route("/clubs")
def clubs():
    search = request.args.get("search", "").strip()
    results = []
    try:
        results = query(
            """SELECT c.club_id, c.club_name,
                      COUNT(p.player_id)                      AS player_count,
                      COALESCE(SUM(ps.appearances), 0)        AS total_appearances,
                      COALESCE(SUM(ps.minutes), 0)            AS total_minutes,
                      COALESCE(SUM(ps.goals), 0)              AS total_goals,
                      COALESCE(SUM(ps.assists), 0)            AS total_assists,
                      COALESCE(SUM(ps.shots), 0)              AS total_shots,
                      COALESCE(SUM(ps.shots_on_target), 0)    AS total_shots_on_target,
                      COALESCE(SUM(ps.passes), 0)             AS total_passes,
                      COALESCE(SUM(ps.successful_passes), 0)  AS total_successful_passes,
                      COALESCE(SUM(ps.clean_sheets), 0)       AS total_clean_sheets,
                      COALESCE(SUM(ps.yellow_cards), 0)       AS total_yellow_cards,
                      COALESCE(SUM(ps.red_cards), 0)          AS total_red_cards
               FROM club c
               LEFT JOIN player p        ON c.club_id = p.club_id
               LEFT JOIN player_stats ps ON p.player_id = ps.player_id
               WHERE c.club_name ILIKE %s
               GROUP BY c.club_id, c.club_name
               ORDER BY c.club_name""",
            (f"%{search}%",),
        )
    except psycopg2.Error as exc:
        flash(f"Database error: {exc}", "error")
    return render_template("clubs.html", clubs=results, search=search)


@app.route("/clubs/<int:club_id>")
def club_detail(club_id):
    """Roster for one club (for the Clubs page to link to)."""
    try:
        club = query("SELECT club_id, club_name FROM club WHERE club_id = %s", (club_id,), one=True)
        if not club:
            flash("Club not found.", "error")
            return redirect(url_for("clubs"))
        roster = query(
            PLAYER_DETAIL_SQL + " WHERE p.club_id = %s ORDER BY p.player_name",
            (club_id,),
        )
    except psycopg2.Error as exc:
        flash(f"Database error: {exc}", "error")
        return redirect(url_for("clubs"))
    return render_template("clubs.html", clubs=[], club=club, players=roster, search="")


# ---------------------------------------------------------------------------
# Insert / Update / Delete players
# ---------------------------------------------------------------------------

def form_options():
    clubs_list = query("SELECT club_id, club_name FROM club ORDER BY club_name")
    nations = query("SELECT nationality_id, country_name FROM nationality ORDER BY country_name")
    return clubs_list, nations


def read_player_form():
    f = request.form
    return {
        "player_name": f["player_name"].strip(),
        "position": f.get("position", "").strip(),
        "club_id": f.get("club_id") or None,
        "nationality_id": f.get("nationality_id") or None,
        "appearances": to_int(f.get("appearances")),
        "minutes": to_int(f.get("minutes")),
        "goals": to_int(f.get("goals")),
        "assists": to_int(f.get("assists")),
    }


def save_stats(cur, player_id, data):
    """Update the player's stats row, or create it if it doesn't exist yet."""
    stats = (data["appearances"], data["minutes"], data["goals"], data["assists"], player_id)
    cur.execute(
        """UPDATE player_stats
           SET appearances = %s, minutes = %s, goals = %s, assists = %s
           WHERE player_id = %s""",
        stats,
    )
    if cur.rowcount == 0:
        cur.execute(
            """INSERT INTO player_stats (appearances, minutes, goals, assists, player_id)
               VALUES (%s, %s, %s, %s, %s)""",
            stats,
        )


@app.route("/players/add", methods=["GET", "POST"])
def add_player():
    if request.method == "POST":
        data = read_player_form()
        try:
            with get_cursor() as cur:
                cur.execute(
                    """INSERT INTO player (player_name, position, club_id, nationality_id)
                       VALUES (%s, %s, %s, %s)
                       RETURNING player_id""",
                    (data["player_name"], data["position"], data["club_id"], data["nationality_id"]),
                )
                player_id = cur.fetchone()["player_id"]
                save_stats(cur, player_id, data)
            flash(f"Added {data['player_name']}.", "success")
            return redirect(url_for("players", search=data["player_name"]))
        except psycopg2.Error as exc:
            flash(f"Database error: {exc}", "error")
    clubs_list, nations = form_options()
    return render_template("form.html", title="Add Player", player=None,
                           clubs=clubs_list, nationalities=nations)


@app.route("/players/<int:player_id>/edit", methods=["GET", "POST"])
def edit_player(player_id):
    if request.method == "POST":
        data = read_player_form()
        try:
            with get_cursor() as cur:
                cur.execute(
                    """UPDATE player
                       SET player_name = %s, position = %s, club_id = %s, nationality_id = %s
                       WHERE player_id = %s""",
                    (data["player_name"], data["position"], data["club_id"],
                     data["nationality_id"], player_id),
                )
                save_stats(cur, player_id, data)
            flash(f"Updated {data['player_name']}.", "success")
            return redirect(url_for("players", search=data["player_name"]))
        except psycopg2.Error as exc:
            flash(f"Database error: {exc}", "error")

    player = query(
        """SELECT p.player_id, p.player_name, p.position, p.club_id, p.nationality_id,
                  ps.appearances, ps.minutes, ps.goals, ps.assists
           FROM player p
           LEFT JOIN player_stats ps ON p.player_id = ps.player_id
           WHERE p.player_id = %s""",
        (player_id,),
        one=True,
    )
    if not player:
        flash("Player not found.", "error")
        return redirect(url_for("players"))
    clubs_list, nations = form_options()
    return render_template("form.html", title="Edit Player", player=player,
                           clubs=clubs_list, nationalities=nations)


@app.route("/players/<int:player_id>/delete", methods=["POST"])
def delete_player(player_id):
    try:
        with get_cursor() as cur:
            # Remove dependent stats rows first so the delete works with or
            # without ON DELETE CASCADE on the foreign keys.
            cur.execute("DELETE FROM goalkeeper_stats WHERE player_id = %s", (player_id,))
            cur.execute("DELETE FROM player_stats WHERE player_id = %s", (player_id,))
            cur.execute("DELETE FROM player WHERE player_id = %s", (player_id,))
            deleted = cur.rowcount
        flash("Player deleted." if deleted else "Player not found.", "success" if deleted else "error")
    except psycopg2.Error as exc:
        flash(f"Database error: {exc}", "error")
    return redirect(url_for("players"))


if __name__ == "__main__":
    app.run(debug=True)
