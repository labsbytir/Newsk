CREATE TABLE IF NOT EXISTS articles (
  url TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  authors TEXT NOT NULL,
  publication TEXT NOT NULL,
  synopsis TEXT NOT NULL,
  tags TEXT NOT NULL,
  category TEXT NOT NULL,
  collected_at TEXT NOT NULL,
  first_seen_at TEXT NOT NULL,
  last_seen_at TEXT NOT NULL,
  content_hash TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_articles_publication ON articles(publication);
CREATE INDEX IF NOT EXISTS idx_articles_category ON articles(category);
CREATE INDEX IF NOT EXISTS idx_articles_collected_at ON articles(collected_at);
CREATE INDEX IF NOT EXISTS idx_articles_first_seen_at ON articles(first_seen_at);
