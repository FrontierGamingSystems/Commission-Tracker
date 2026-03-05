-- Vanguard Bingo Commission Tracker - Database Schema
-- Run this FIRST in Supabase SQL Editor

-- Enable pgcrypto for password hashing
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ============================================================
-- CORE TABLES
-- ============================================================

CREATE TABLE locations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL UNIQUE,
  short_code TEXT NOT NULL UNIQUE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE employees (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  employee_code TEXT UNIQUE NOT NULL,
  position TEXT NOT NULL,
  position2 TEXT,
  email TEXT,
  cell_phone TEXT,
  birth_month INT CHECK (birth_month BETWEEN 1 AND 12),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  referred_by UUID REFERENCES employees(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE profiles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  display_name TEXT NOT NULL,
  email TEXT NOT NULL UNIQUE,
  password_hash TEXT NOT NULL,
  role TEXT NOT NULL DEFAULT 'employee' CHECK (role IN ('employee', 'admin')),
  employee_id UUID REFERENCES employees(id) ON DELETE SET NULL,
  login_count INT NOT NULL DEFAULT 0,
  last_login_at TIMESTAMPTZ,
  current_streak INT NOT NULL DEFAULT 0,
  longest_streak INT NOT NULL DEFAULT 0,
  last_streak_date DATE,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE rpa_defaults (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  location_id UUID NOT NULL REFERENCES locations(id) ON DELETE CASCADE,
  day_of_week INT NOT NULL CHECK (day_of_week BETWEEN 0 AND 6),
  shift TEXT NOT NULL CHECK (shift IN ('AM', 'PM')),
  target_rpa NUMERIC(10,2) NOT NULL DEFAULT 0,
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(location_id, day_of_week, shift)
);

CREATE TABLE sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  location_id UUID NOT NULL REFERENCES locations(id),
  session_date DATE NOT NULL,
  shift TEXT NOT NULL CHECK (shift IN ('AM', 'PM')),
  day_of_week INT NOT NULL CHECK (day_of_week BETWEEN 0 AND 6),
  target_rpa NUMERIC(10,2),
  actual_rpa NUMERIC(10,2),
  attendance INT,
  comm_rate NUMERIC(5,4) NOT NULL DEFAULT 0.15,
  status TEXT NOT NULL DEFAULT 'scheduled' CHECK (status IN ('scheduled', 'completed', 'cancelled')),
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(location_id, session_date, shift)
);

CREATE TABLE session_shares (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id UUID NOT NULL REFERENCES sessions(id) ON DELETE CASCADE,
  employee_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
  shares NUMERIC(3,1) NOT NULL DEFAULT 1.0 CHECK (shares >= 0 AND shares <= 3),
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(session_id, employee_id)
);

CREATE TABLE commission_payouts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id UUID NOT NULL REFERENCES sessions(id) ON DELETE CASCADE,
  employee_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
  shares NUMERIC(3,1) NOT NULL,
  total_shares_in_session NUMERIC(6,1) NOT NULL,
  commission_pool NUMERIC(10,2) NOT NULL,
  payout_amount NUMERIC(10,2) NOT NULL,
  calculated_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(session_id, employee_id)
);

-- ============================================================
-- GAMIFICATION TABLES
-- ============================================================

CREATE TABLE card_views (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  payout_id UUID NOT NULL REFERENCES commission_payouts(id) ON DELETE CASCADE,
  profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  viewed_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(payout_id, profile_id)
);

CREATE TABLE tier_titles (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL UNIQUE,
  min_cumulative_commission NUMERIC(10,2) NOT NULL,
  ordinal INT NOT NULL UNIQUE,
  bonus_amount NUMERIC(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE nicknames (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nickname TEXT NOT NULL UNIQUE,
  assigned_to UUID REFERENCES employees(id) ON DELETE SET NULL,
  assigned_at TIMESTAMPTZ,
  milestone_type TEXT
);

CREATE TABLE login_tracking (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  profile_id UUID NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  logged_in_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- REFERRAL TABLES
-- ============================================================

CREATE TABLE referral_bonuses (
  id SERIAL PRIMARY KEY,
  trigger_type TEXT NOT NULL CHECK (trigger_type IN ('hire', 'tier_reached')),
  trigger_value TEXT NOT NULL,
  bonus_amount NUMERIC(10,2) NOT NULL,
  description TEXT
);

CREATE TABLE referral_payouts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  referrer_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
  referred_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
  bonus_id INT NOT NULL REFERENCES referral_bonuses(id),
  amount NUMERIC(10,2) NOT NULL,
  earned_at TIMESTAMPTZ DEFAULT NOW(),
  paid BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE tier_bonus_payouts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  employee_id UUID NOT NULL REFERENCES employees(id) ON DELETE CASCADE,
  tier_id INT NOT NULL REFERENCES tier_titles(id),
  amount NUMERIC(10,2) NOT NULL,
  earned_at TIMESTAMPTZ DEFAULT NOW(),
  paid BOOLEAN NOT NULL DEFAULT FALSE,
  UNIQUE(employee_id, tier_id)
);

CREATE TABLE referral_submissions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  referrer_id UUID NOT NULL REFERENCES employees(id),
  referral_name TEXT NOT NULL,
  referral_email TEXT,
  referral_phone TEXT,
  status TEXT NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'contacted', 'hired', 'declined')),
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);

-- ============================================================
-- INDEXES
-- ============================================================

CREATE INDEX idx_sessions_location ON sessions(location_id);
CREATE INDEX idx_sessions_date ON sessions(session_date);
CREATE INDEX idx_session_shares_session ON session_shares(session_id);
CREATE INDEX idx_session_shares_employee ON session_shares(employee_id);
CREATE INDEX idx_commission_payouts_session ON commission_payouts(session_id);
CREATE INDEX idx_commission_payouts_employee ON commission_payouts(employee_id);
CREATE INDEX idx_card_views_profile ON card_views(profile_id);
CREATE INDEX idx_login_tracking_profile ON login_tracking(profile_id);
CREATE INDEX idx_login_tracking_date ON login_tracking(logged_in_at);
CREATE INDEX idx_employees_active ON employees(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_referral_payouts_referrer ON referral_payouts(referrer_id);
CREATE INDEX idx_referral_submissions_referrer ON referral_submissions(referrer_id);

-- ============================================================
-- ROW LEVEL SECURITY (open for internal tool)
-- ============================================================

ALTER TABLE locations ENABLE ROW LEVEL SECURITY;
ALTER TABLE employees ENABLE ROW LEVEL SECURITY;
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE rpa_defaults ENABLE ROW LEVEL SECURITY;
ALTER TABLE sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE session_shares ENABLE ROW LEVEL SECURITY;
ALTER TABLE commission_payouts ENABLE ROW LEVEL SECURITY;
ALTER TABLE card_views ENABLE ROW LEVEL SECURITY;
ALTER TABLE tier_titles ENABLE ROW LEVEL SECURITY;
ALTER TABLE nicknames ENABLE ROW LEVEL SECURITY;
ALTER TABLE login_tracking ENABLE ROW LEVEL SECURITY;
ALTER TABLE referral_bonuses ENABLE ROW LEVEL SECURITY;
ALTER TABLE referral_payouts ENABLE ROW LEVEL SECURITY;
ALTER TABLE tier_bonus_payouts ENABLE ROW LEVEL SECURITY;
ALTER TABLE referral_submissions ENABLE ROW LEVEL SECURITY;

-- Open read/write for all tables via anon key (auth handled at app level)
DO $$
DECLARE
  t TEXT;
BEGIN
  FOR t IN SELECT unnest(ARRAY[
    'locations','employees','profiles','rpa_defaults','sessions',
    'session_shares','commission_payouts','card_views','tier_titles',
    'nicknames','login_tracking','referral_bonuses','referral_payouts',
    'tier_bonus_payouts','referral_submissions'
  ])
  LOOP
    EXECUTE format('CREATE POLICY "Allow all for %s" ON %s FOR ALL USING (true) WITH CHECK (true)', t, t);
  END LOOP;
END $$;
