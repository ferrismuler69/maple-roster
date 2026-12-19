CREATE TABLE IF NOT EXISTS map_bookings (
  id TEXT PRIMARY KEY,
  map_id TEXT NOT NULL,
  platform INTEGER NOT NULL CHECK (platform BETWEEN 0 AND 4),
  ign TEXT NOT NULL,
  start_ms INTEGER NOT NULL,
  end_ms INTEGER NOT NULL CHECK (end_ms > start_ms),
  cancel_hash TEXT NOT NULL
);
CREATE INDEX IF NOT EXISTS booking_lookup ON map_bookings (map_id, platform, start_ms, end_ms);
CREATE TABLE IF NOT EXISTS map_settings (
  map_id TEXT PRIMARY KEY,
  platforms TEXT NOT NULL
);
