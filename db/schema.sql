CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE trials (
    nct_id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    conditions TEXT[],
    phase TEXT,
    status TEXT,
    min_age TEXT,
    max_age TEXT,
    sex TEXT,
    criteria_text TEXT,
    locations JSONB,
    last_updated DATE
);

CREATE TABLE criteria (
    id SERIAL PRIMARY KEY,
    nct_id TEXT REFERENCES trials(nct_id) ON DELETE CASCADE,
    kind TEXT CHECK (kind IN ('inclusion', 'exclusion')),
    raw_text TEXT,
    parsed JSONB
);

CREATE TABLE trial_embeddings (
    nct_id TEXT PRIMARY KEY REFERENCES trials(nct_id) ON DELETE CASCADE,
    embedding vector(1536)
);