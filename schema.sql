-- FitPro Database Schema
-- Run this in the Supabase SQL Editor: https://supabase.com/dashboard/project/wjeyehsiknlqljtzhzeb/sql/new

-- Users table (custom auth - no Supabase auth)
CREATE TABLE IF NOT EXISTS app_users (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  email TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'student',
  purchase_date TIMESTAMPTZ,
  access_expires_at TIMESTAMPTZ,
  assigned_protocols JSONB DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Protocols table (includes divisions + exercises as nested JSONB)
CREATE TABLE IF NOT EXISTS protocols (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT DEFAULT '',
  validity_months INTEGER DEFAULT 12,
  divisions JSONB DEFAULT '[]'::jsonb,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- Disable Row Level Security (app handles auth at application level)
ALTER TABLE app_users DISABLE ROW LEVEL SECURITY;
ALTER TABLE protocols DISABLE ROW LEVEL SECURITY;

-- Grant anon key full access
GRANT ALL ON app_users TO anon;
GRANT ALL ON protocols TO anon;

-- Storage bucket for exercise photos
INSERT INTO storage.buckets (id, name, public)
VALUES ('exercise-photos', 'exercise-photos', true)
ON CONFLICT (id) DO NOTHING;
