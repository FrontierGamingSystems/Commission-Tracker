-- Vanguard Bingo Commission Tracker - RPC Functions
-- Run this SECOND in Supabase SQL Editor (after schema.sql)

-- ============================================================
-- AUTH FUNCTIONS
-- ============================================================

CREATE OR REPLACE FUNCTION create_profile(p_name TEXT, p_email TEXT, p_password TEXT, p_employee_id UUID)
RETURNS UUID AS $$
DECLARE v_id UUID;
BEGIN
  INSERT INTO profiles (display_name, email, password_hash, employee_id)
  VALUES (p_name, LOWER(p_email), crypt(p_password, gen_salt('bf')), p_employee_id)
  RETURNING id INTO v_id;
  RETURN v_id;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE OR REPLACE FUNCTION verify_login(p_email TEXT, p_password TEXT)
RETURNS TABLE(id UUID, display_name TEXT, role TEXT, employee_id UUID) AS $$
BEGIN
  -- Update login tracking
  UPDATE profiles p
  SET login_count = p.login_count + 1,
      last_login_at = NOW(),
      current_streak = CASE
        WHEN p.last_streak_date = CURRENT_DATE THEN p.current_streak
        WHEN p.last_streak_date = CURRENT_DATE - 1 THEN p.current_streak + 1
        ELSE 1
      END,
      longest_streak = GREATEST(p.longest_streak, CASE
        WHEN p.last_streak_date = CURRENT_DATE THEN p.current_streak
        WHEN p.last_streak_date = CURRENT_DATE - 1 THEN p.current_streak + 1
        ELSE 1
      END),
      last_streak_date = CURRENT_DATE
  WHERE p.email = LOWER(p_email)
    AND p.password_hash = crypt(p_password, p.password_hash);

  RETURN QUERY
  SELECT p.id, p.display_name, p.role, p.employee_id
  FROM profiles p
  WHERE p.email = LOWER(p_email)
    AND p.password_hash = crypt(p_password, p.password_hash);
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- ============================================================
-- SESSION HELPERS
-- ============================================================

CREATE OR REPLACE FUNCTION get_session_computed(p_session_id UUID)
RETURNS TABLE(
  rpa_threshold NUMERIC,
  is_qualifying BOOLEAN,
  commission_pool NUMERIC
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    s.target_rpa AS rpa_threshold,
    CASE WHEN s.actual_rpa IS NOT NULL AND s.actual_rpa > s.target_rpa
      THEN TRUE ELSE FALSE END AS is_qualifying,
    CASE WHEN s.actual_rpa IS NOT NULL AND s.actual_rpa > s.target_rpa
      THEN ROUND((s.actual_rpa - s.target_rpa) * s.attendance * s.comm_rate, 2)
      ELSE 0 END AS commission_pool
  FROM sessions s
  WHERE s.id = p_session_id;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- COMMISSION CALCULATION
-- ============================================================

CREATE OR REPLACE FUNCTION finalize_session_payouts(p_session_id UUID)
RETURNS TABLE(employee_name TEXT, payout NUMERIC) AS $$
DECLARE
  v_total_shares NUMERIC;
  v_pool NUMERIC;
  v_threshold NUMERIC;
  v_actual NUMERIC;
  v_attendance INT;
  v_comm_rate NUMERIC;
BEGIN
  -- Get session data
  SELECT s.target_rpa, s.actual_rpa, s.attendance, s.comm_rate
  INTO v_threshold, v_actual, v_attendance, v_comm_rate
  FROM sessions s WHERE s.id = p_session_id;

  IF v_actual IS NULL OR v_attendance IS NULL THEN
    RAISE EXCEPTION 'Session results not yet entered';
  END IF;

  -- Calculate pool
  IF v_actual <= v_threshold THEN
    v_pool := 0;
  ELSE
    v_pool := ROUND((v_actual - v_threshold) * v_attendance * v_comm_rate, 2);
  END IF;

  -- Get total shares
  SELECT COALESCE(SUM(ss.shares), 0) INTO v_total_shares
  FROM session_shares ss WHERE ss.session_id = p_session_id;

  IF v_total_shares <= 0 THEN
    RAISE EXCEPTION 'No shares assigned for this session';
  END IF;

  -- Delete existing payouts for recalculation
  DELETE FROM commission_payouts WHERE session_id = p_session_id;

  -- Insert calculated payouts
  INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
  SELECT
    p_session_id,
    ss.employee_id,
    ss.shares,
    v_total_shares,
    v_pool,
    ROUND((ss.shares / v_total_shares) * v_pool, 2)
  FROM session_shares ss
  WHERE ss.session_id = p_session_id AND ss.shares > 0;

  -- Update session status
  UPDATE sessions SET status = 'completed', updated_at = NOW() WHERE id = p_session_id;

  -- Return results
  RETURN QUERY
  SELECT e.first_name || ' ' || e.last_name, cp.payout_amount
  FROM commission_payouts cp
  JOIN employees e ON e.id = cp.employee_id
  WHERE cp.session_id = p_session_id
  ORDER BY cp.payout_amount DESC;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- TIER & NICKNAME FUNCTIONS
-- ============================================================

CREATE OR REPLACE FUNCTION get_employee_tier(p_employee_id UUID)
RETURNS TABLE(
  current_title TEXT,
  cumulative_commission NUMERIC,
  qualifying_sessions BIGINT,
  has_nickname BOOLEAN,
  next_title TEXT,
  next_threshold NUMERIC,
  current_ordinal INT
) AS $$
BEGIN
  RETURN QUERY
  WITH cumulative AS (
    SELECT COALESCE(SUM(payout_amount), 0) AS total
    FROM commission_payouts WHERE employee_id = p_employee_id
  ),
  qual_count AS (
    SELECT COUNT(DISTINCT cp.session_id) AS cnt
    FROM commission_payouts cp WHERE cp.employee_id = p_employee_id
  ),
  nick_check AS (
    SELECT EXISTS(SELECT 1 FROM nicknames n WHERE n.assigned_to = p_employee_id) AS has_nick
  ),
  current_tier AS (
    SELECT tt.title, tt.min_cumulative_commission, tt.ordinal
    FROM tier_titles tt, cumulative c
    WHERE tt.min_cumulative_commission <= c.total
    ORDER BY tt.ordinal DESC
    LIMIT 1
  ),
  next_tier AS (
    SELECT tt.title AS next_title, tt.min_cumulative_commission AS next_threshold
    FROM tier_titles tt, current_tier ct
    WHERE tt.ordinal = ct.ordinal + 1
    LIMIT 1
  )
  SELECT
    ct.title,
    c.total,
    qc.cnt,
    nc.has_nick,
    nt.next_title,
    nt.next_threshold,
    ct.ordinal
  FROM cumulative c
  CROSS JOIN qual_count qc
  CROSS JOIN nick_check nc
  CROSS JOIN current_tier ct
  LEFT JOIN next_tier nt ON TRUE;
END;
$$ LANGUAGE plpgsql;

-- Helper: get qualifying session IDs
CREATE OR REPLACE FUNCTION get_qualifying_sessions()
RETURNS TABLE(id UUID) AS $$
BEGIN
  RETURN QUERY
  SELECT s.id
  FROM sessions s
  WHERE s.status = 'completed'
    AND s.actual_rpa IS NOT NULL
    AND s.actual_rpa > s.target_rpa;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION assign_nickname_if_eligible(p_employee_id UUID)
RETURNS TEXT AS $$
DECLARE
  v_session_count INT;
  v_existing TEXT;
  v_nickname TEXT;
BEGIN
  -- Check if already has a nickname
  SELECT n.nickname INTO v_existing
  FROM nicknames n WHERE n.assigned_to = p_employee_id;
  IF v_existing IS NOT NULL THEN
    RETURN v_existing;
  END IF;

  -- Count qualifying sessions this employee participated in
  SELECT COUNT(DISTINCT ss.session_id) INTO v_session_count
  FROM session_shares ss
  JOIN sessions s ON s.id = ss.session_id
  WHERE ss.employee_id = p_employee_id
    AND s.status = 'completed'
    AND s.actual_rpa IS NOT NULL
    AND s.actual_rpa > s.target_rpa;

  -- Assign at 2+ qualifying sessions
  IF v_session_count >= 2 THEN
    SELECT n.nickname INTO v_nickname
    FROM nicknames n
    WHERE n.assigned_to IS NULL
    ORDER BY random()
    LIMIT 1;

    IF v_nickname IS NOT NULL THEN
      UPDATE nicknames SET assigned_to = p_employee_id, assigned_at = NOW(), milestone_type = 'sessions_2'
      WHERE nickname = v_nickname;
      RETURN v_nickname;
    END IF;
  END IF;

  RETURN NULL;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION reroll_nickname(p_employee_id UUID)
RETURNS TEXT AS $$
DECLARE
  v_new_nickname TEXT;
BEGIN
  -- Release current nickname
  UPDATE nicknames
  SET assigned_to = NULL, assigned_at = NULL, milestone_type = NULL
  WHERE assigned_to = p_employee_id;

  -- Pick a new random unassigned nickname
  SELECT n.nickname INTO v_new_nickname
  FROM nicknames n
  WHERE n.assigned_to IS NULL
  ORDER BY random()
  LIMIT 1;

  IF v_new_nickname IS NOT NULL THEN
    UPDATE nicknames
    SET assigned_to = p_employee_id, assigned_at = NOW(), milestone_type = 'reroll'
    WHERE nickname = v_new_nickname;
  END IF;

  RETURN v_new_nickname;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- REFERRAL BONUS CHECK
-- ============================================================

CREATE OR REPLACE FUNCTION check_referral_bonuses(p_employee_id UUID)
RETURNS TABLE(referrer_name TEXT, bonus_amount NUMERIC, trigger_desc TEXT) AS $$
DECLARE
  v_referrer UUID;
  v_tier_title TEXT;
  v_bonus_id INT;
  v_amount NUMERIC;
BEGIN
  -- Get referrer
  SELECT e.referred_by INTO v_referrer
  FROM employees e WHERE e.id = p_employee_id;

  IF v_referrer IS NULL THEN
    RETURN;
  END IF;

  -- Get current tier
  SELECT ct.current_title INTO v_tier_title
  FROM get_employee_tier(p_employee_id) ct;

  -- Check for unpaid tier-based referral bonuses
  FOR v_bonus_id, v_amount IN
    SELECT rb.id, rb.bonus_amount
    FROM referral_bonuses rb
    WHERE rb.trigger_type = 'tier_reached'
      AND rb.trigger_value = v_tier_title
      AND NOT EXISTS (
        SELECT 1 FROM referral_payouts rp
        WHERE rp.referrer_id = v_referrer
          AND rp.referred_id = p_employee_id
          AND rp.bonus_id = rb.id
      )
  LOOP
    INSERT INTO referral_payouts (referrer_id, referred_id, bonus_id, amount)
    VALUES (v_referrer, p_employee_id, v_bonus_id, v_amount);

    RETURN QUERY
    SELECT e.first_name || ' ' || e.last_name, v_amount, 'Referral: ' || v_tier_title
    FROM employees e WHERE e.id = v_referrer;
  END LOOP;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- TIER BONUS CHECK (personal milestone bonuses)
-- ============================================================

CREATE OR REPLACE FUNCTION check_tier_bonuses(p_employee_id UUID)
RETURNS TABLE(tier_name TEXT, bonus NUMERIC) AS $$
DECLARE
  v_cumulative NUMERIC;
  v_tier RECORD;
BEGIN
  SELECT COALESCE(SUM(payout_amount), 0) INTO v_cumulative
  FROM commission_payouts WHERE employee_id = p_employee_id;

  FOR v_tier IN
    SELECT tt.id, tt.title, tt.min_cumulative_commission, tt.bonus_amount
    FROM tier_titles tt
    WHERE tt.bonus_amount > 0
      AND tt.min_cumulative_commission <= v_cumulative
      AND NOT EXISTS (
        SELECT 1 FROM tier_bonus_payouts tbp
        WHERE tbp.employee_id = p_employee_id AND tbp.tier_id = tt.id
      )
    ORDER BY tt.ordinal
  LOOP
    INSERT INTO tier_bonus_payouts (employee_id, tier_id, amount)
    VALUES (p_employee_id, v_tier.id, v_tier.bonus_amount);

    RETURN QUERY SELECT v_tier.title, v_tier.bonus_amount;
  END LOOP;
END;
$$ LANGUAGE plpgsql;

-- ============================================================
-- PAY PERIOD REPORT
-- ============================================================

CREATE OR REPLACE FUNCTION get_pay_period_report(p_start DATE, p_end DATE)
RETURNS TABLE(
  employee_code TEXT,
  first_name TEXT,
  last_name TEXT,
  "position" TEXT,
  sessions_worked BIGINT,
  total_shares NUMERIC,
  total_commission NUMERIC,
  referral_bonuses NUMERIC,
  tier_bonuses NUMERIC,
  grand_total NUMERIC
) AS $$
BEGIN
  RETURN QUERY
  SELECT
    e.employee_code,
    e.first_name,
    e.last_name,
    e.position,
    COUNT(DISTINCT cp.session_id) AS sessions_worked,
    COALESCE(SUM(cp.shares), 0) AS total_shares,
    COALESCE(SUM(cp.payout_amount), 0) AS total_commission,
    COALESCE(rb_total.amount, 0) AS referral_bonuses,
    COALESCE(tb_total.amount, 0) AS tier_bonuses,
    COALESCE(SUM(cp.payout_amount), 0) + COALESCE(rb_total.amount, 0) + COALESCE(tb_total.amount, 0) AS grand_total
  FROM employees e
  LEFT JOIN commission_payouts cp ON cp.employee_id = e.id
    AND cp.session_id IN (
      SELECT s.id FROM sessions s
      WHERE s.session_date BETWEEN p_start AND p_end
        AND s.status = 'completed'
    )
  LEFT JOIN LATERAL (
    SELECT COALESCE(SUM(rp.amount), 0) AS amount
    FROM referral_payouts rp
    WHERE rp.referrer_id = e.id
      AND rp.earned_at::date BETWEEN p_start AND p_end
  ) rb_total ON TRUE
  LEFT JOIN LATERAL (
    SELECT COALESCE(SUM(tbp.amount), 0) AS amount
    FROM tier_bonus_payouts tbp
    WHERE tbp.employee_id = e.id
      AND tbp.earned_at::date BETWEEN p_start AND p_end
  ) tb_total ON TRUE
  WHERE e.is_active = TRUE
  GROUP BY e.id, e.employee_code, e.first_name, e.last_name, e.position, rb_total.amount, tb_total.amount
  HAVING COALESCE(SUM(cp.payout_amount), 0) + COALESCE(rb_total.amount, 0) + COALESCE(tb_total.amount, 0) > 0
  ORDER BY e.last_name, e.first_name;
END;
$$ LANGUAGE plpgsql;
