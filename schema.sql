-- Minimal table used by the Flask demo.
-- If your Phase 2 database already has steam_games, compare column names first.
CREATE TABLE IF NOT EXISTS steam_games (
    appid INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(10,2) DEFAULT 0 CHECK (price >= 0),
    positive_ratings INTEGER DEFAULT 0 CHECK (positive_ratings >= 0),
    negative_ratings INTEGER DEFAULT 0 CHECK (negative_ratings >= 0)
);

CREATE INDEX IF NOT EXISTS idx_steam_games_name ON steam_games(name);

INSERT INTO steam_games (appid, name, price, positive_ratings, negative_ratings)
VALUES
  (1001, 'Demo Game One', 9.99, 120, 10),
  (1002, 'Demo Game Two', 19.99, 85, 7)
ON CONFLICT (appid) DO NOTHING;
