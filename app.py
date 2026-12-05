import os
from flask import Flask, render_template, request, redirect, url_for, flash
from dotenv import load_dotenv
import psycopg2
from psycopg2.extras import RealDictCursor

load_dotenv()
app = Flask(__name__)
app.secret_key = os.getenv("SECRET_KEY", "dev-secret-key")


def get_db_connection():
    return psycopg2.connect(
        host=os.getenv("DB_HOST", "localhost"),
        port=os.getenv("DB_PORT", "5432"),
        dbname=os.getenv("DB_NAME", "steam_db"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD", ""),
        cursor_factory=RealDictCursor,
    )


@app.route("/")
def index():
    search = request.args.get("search", "").strip()
    with get_db_connection() as conn:
        with conn.cursor() as cur:
            if search:
                cur.execute(
                    """SELECT appid, name, price, positive_ratings, negative_ratings
                       FROM steam_games
                       WHERE name ILIKE %s
                       ORDER BY name
                       LIMIT 100""",
                    (f"%{search}%",),
                )
            else:
                cur.execute(
                    """SELECT appid, name, price, positive_ratings, negative_ratings
                       FROM steam_games
                       ORDER BY name
                       LIMIT 100"""
                )
            games = cur.fetchall()
    return render_template("index.html", games=games, search=search)


@app.route("/add", methods=["GET", "POST"])
def add_game():
    if request.method == "POST":
        appid = request.form["appid"]
        name = request.form["name"].strip()
        price = request.form.get("price") or 0
        positive = request.form.get("positive_ratings") or 0
        negative = request.form.get("negative_ratings") or 0
        try:
            with get_db_connection() as conn:
                with conn.cursor() as cur:
                    cur.execute(
                        """INSERT INTO steam_games
                           (appid, name, price, positive_ratings, negative_ratings)
                           VALUES (%s, %s, %s, %s, %s)""",
                        (appid, name, price, positive, negative),
                    )
            flash("Game added successfully.", "success")
            return redirect(url_for("index"))
        except psycopg2.Error as exc:
            flash(f"Database error: {exc.pgerror or exc}", "error")
    return render_template("form.html", title="Add Game", game=None)


@app.route("/edit/<int:appid>", methods=["GET", "POST"])
def edit_game(appid):
    with get_db_connection() as conn:
        with conn.cursor() as cur:
            if request.method == "POST":
                cur.execute(
                    """UPDATE steam_games
                       SET name=%s, price=%s, positive_ratings=%s, negative_ratings=%s
                       WHERE appid=%s""",
                    (
                        request.form["name"].strip(),
                        request.form.get("price") or 0,
                        request.form.get("positive_ratings") or 0,
                        request.form.get("negative_ratings") or 0,
                        appid,
                    ),
                )
                flash("Game updated successfully.", "success")
                return redirect(url_for("index"))
            cur.execute(
                """SELECT appid, name, price, positive_ratings, negative_ratings
                   FROM steam_games WHERE appid=%s""",
                (appid,),
            )
            game = cur.fetchone()
    if not game:
        flash("Game not found.", "error")
        return redirect(url_for("index"))
    return render_template("form.html", title="Edit Game", game=game)


@app.route("/delete/<int:appid>", methods=["POST"])
def delete_game(appid):
    with get_db_connection() as conn:
        with conn.cursor() as cur:
            cur.execute("DELETE FROM steam_games WHERE appid=%s", (appid,))
    flash("Game deleted successfully.", "success")
    return redirect(url_for("index"))


if __name__ == "__main__":
    app.run(debug=True)
