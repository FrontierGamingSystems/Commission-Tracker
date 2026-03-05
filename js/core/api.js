// Centralized API / Data Access Layer
const API = {
  // ---- Employees ----
  async getEmployees(activeOnly = true) {
    let q = db.from('employees').select('*').order('last_name');
    if (activeOnly) q = q.eq('is_active', true);
    const { data, error } = await q;
    if (error) throw error;
    return data;
  },

  async getEmployee(id) {
    const { data, error } = await db.from('employees').select('*').eq('id', id).single();
    if (error) throw error;
    return data;
  },

  async upsertEmployee(emp) {
    emp.updated_at = new Date().toISOString();
    const { data, error } = await db.from('employees').upsert(emp).select().single();
    if (error) throw error;
    return data;
  },

  // ---- Locations ----
  async getLocations() {
    const { data, error } = await db.from('locations').select('*').order('name');
    if (error) throw error;
    return data;
  },

  // ---- RPA Defaults ----
  async getRpaDefaults() {
    const { data, error } = await db.from('rpa_defaults').select('*, locations(name, short_code)').order('day_of_week').order('shift');
    if (error) throw error;
    return data;
  },

  async upsertRpaDefault(item) {
    item.updated_at = new Date().toISOString();
    const { data, error } = await db.from('rpa_defaults').upsert(item).select().single();
    if (error) throw error;
    return data;
  },

  // ---- Sessions ----
  async getSessions(filters = {}) {
    let q = db.from('sessions').select('*, locations(name, short_code)').order('session_date', { ascending: false }).order('shift');
    if (filters.locationId) q = q.eq('location_id', filters.locationId);
    if (filters.startDate) q = q.gte('session_date', filters.startDate);
    if (filters.endDate) q = q.lte('session_date', filters.endDate);
    if (filters.status) q = q.eq('status', filters.status);
    const { data, error } = await q;
    if (error) throw error;
    return data;
  },

  async getSession(id) {
    const { data, error } = await db.from('sessions').select('*, locations(name, short_code)').eq('id', id).single();
    if (error) throw error;
    return data;
  },

  async createSession(session) {
    const { data, error } = await db.from('sessions').insert(session).select().single();
    if (error) throw error;
    return data;
  },

  async updateSession(id, updates) {
    updates.updated_at = new Date().toISOString();
    const { data, error } = await db.from('sessions').update(updates).eq('id', id).select().single();
    if (error) throw error;
    return data;
  },

  // ---- Session Shares ----
  async getSessionShares(sessionId) {
    const { data, error } = await db.from('session_shares')
      .select('*, employees(first_name, last_name, position)')
      .eq('session_id', sessionId)
      .order('created_at');
    if (error) throw error;
    return data;
  },

  async upsertSessionShares(shares) {
    const { data, error } = await db.from('session_shares').upsert(shares).select();
    if (error) throw error;
    return data;
  },

  async deleteSessionShare(id) {
    const { error } = await db.from('session_shares').delete().eq('id', id);
    if (error) throw error;
  },

  // ---- Commission ----
  async finalizeSession(sessionId) {
    const { data, error } = await db.rpc('finalize_session_payouts', { p_session_id: sessionId });
    if (error) throw error;
    return data;
  },

  async getPayoutsForSession(sessionId) {
    const { data, error } = await db.from('commission_payouts')
      .select('*, employees(first_name, last_name, position)')
      .eq('session_id', sessionId)
      .order('payout_amount', { ascending: false });
    if (error) throw error;
    return data;
  },

  async getPayoutsForEmployee(employeeId, startDate, endDate) {
    let q = db.from('commission_payouts')
      .select('*, sessions(session_date, shift, location_id, locations(name, short_code))')
      .eq('employee_id', employeeId)
      .order('calculated_at', { ascending: false });
    if (startDate || endDate) {
      // Filter by session date requires a join filter
      // We'll filter client-side for simplicity
    }
    const { data, error } = await q;
    if (error) throw error;
    if (startDate || endDate) {
      return data.filter(p => {
        const d = p.sessions?.session_date;
        if (startDate && d < startDate) return false;
        if (endDate && d > endDate) return false;
        return true;
      });
    }
    return data;
  },

  // ---- Unflipped Cards ----
  async getUnflippedCards(profileId, employeeId) {
    const { data, error } = await db.from('commission_payouts')
      .select('*, sessions(session_date, shift, locations(name, short_code))')
      .eq('employee_id', employeeId)
      .not('id', 'in', `(SELECT payout_id FROM card_views WHERE profile_id = '${profileId}')`)
      .order('calculated_at', { ascending: false });
    // Supabase doesn't support subquery filters easily, so we do it differently
    if (error) {
      // Fallback: get all payouts and filter
      const { data: allPayouts } = await db.from('commission_payouts')
        .select('*, sessions(session_date, shift, locations(name, short_code))')
        .eq('employee_id', employeeId);
      const { data: views } = await db.from('card_views')
        .select('payout_id')
        .eq('profile_id', profileId);
      const viewedIds = new Set((views || []).map(v => v.payout_id));
      return (allPayouts || []).filter(p => !viewedIds.has(p.id));
    }
    return data || [];
  },

  async getUnflippedCardsSimple(profileId, employeeId) {
    // Get all payouts for this employee
    const { data: allPayouts } = await db.from('commission_payouts')
      .select('*, sessions(session_date, shift, locations(name, short_code))')
      .eq('employee_id', employeeId)
      .order('calculated_at', { ascending: false });
    // Get all viewed cards
    const { data: views } = await db.from('card_views')
      .select('payout_id')
      .eq('profile_id', profileId);
    const viewedIds = new Set((views || []).map(v => v.payout_id));
    return (allPayouts || []).filter(p => !viewedIds.has(p.id));
  },

  async markCardViewed(payoutId, profileId) {
    const { error } = await db.from('card_views').insert({ payout_id: payoutId, profile_id: profileId });
    if (error && !error.message.includes('duplicate')) throw error;
  },

  // ---- Earnings Leaderboard ----
  async getEarningsLeaderboard(startDate, endDate, locationId) {
    // Batch: fetch payouts, employees, nicknames, tiers in parallel
    const [{ data: allPayouts }, employees, { data: allNicknames }, tiers, { data: allPayoutsForTiers }] = await Promise.all([
      db.from('commission_payouts').select('*, sessions(session_date, location_id)'),
      this.getEmployees(false),
      db.from('nicknames').select('nickname, assigned_to').not('assigned_to', 'is', null),
      this.getTierTitles(),
      db.from('commission_payouts').select('employee_id, payout_amount')
    ]);

    // Filter payouts by date/location for leaderboard
    let filtered = allPayouts || [];
    if (startDate || endDate) {
      filtered = filtered.filter(p => {
        const d = p.sessions?.session_date;
        if (!d) return false;
        if (startDate && d < startDate) return false;
        if (endDate && d > endDate) return false;
        return true;
      });
    }
    if (locationId) {
      filtered = filtered.filter(p => p.sessions?.location_id === locationId);
    }

    // Group filtered payouts by employee
    const byEmp = {};
    filtered.forEach(p => {
      if (!byEmp[p.employee_id]) byEmp[p.employee_id] = { employee_id: p.employee_id, total_earnings: 0, session_count: 0 };
      byEmp[p.employee_id].total_earnings += Number(p.payout_amount);
      byEmp[p.employee_id].session_count += 1;
    });

    // Build lookup maps
    const empMap = {};
    employees.forEach(e => { empMap[e.id] = e; });
    const nickMap = {};
    (allNicknames || []).forEach(n => { nickMap[n.assigned_to] = n.nickname; });

    // Compute cumulative earnings per employee for tier lookup
    const cumulativeByEmp = {};
    (allPayoutsForTiers || []).forEach(p => {
      cumulativeByEmp[p.employee_id] = (cumulativeByEmp[p.employee_id] || 0) + Number(p.payout_amount);
    });
    const sortedTiers = [...tiers].sort((a, b) => b.ordinal - a.ordinal);

    const results = Object.keys(byEmp).map(empId => {
      const emp = empMap[empId];
      if (!emp) return null;
      const cumulative = cumulativeByEmp[empId] || 0;
      const tier = sortedTiers.find(t => cumulative >= Number(t.min_cumulative_commission));
      return {
        employee_id: empId,
        first_name: emp.first_name,
        last_name: emp.last_name,
        nickname: nickMap[empId] || null,
        tier_title: tier?.title || 'Rookie',
        total_earnings: Math.round(byEmp[empId].total_earnings * 100) / 100,
        session_count: byEmp[empId].session_count
      };
    }).filter(Boolean);

    results.sort((a, b) => b.total_earnings - a.total_earnings);
    return results;
  },

  // ---- Employee Session History (all sessions including non-qualifying) ----
  async getEmployeeSessionHistory(employeeId, startDate, endDate) {
    // Get all shares for this employee
    const { data: shares } = await db.from('session_shares')
      .select('session_id, shares')
      .eq('employee_id', employeeId);
    if (!shares || shares.length === 0) return [];

    const sessionIds = [...new Set(shares.map(s => s.session_id))];
    const shareMap = {};
    shares.forEach(s => { shareMap[s.session_id] = s.shares; });

    // Get all those sessions
    const { data: sessions } = await db.from('sessions')
      .select('*, locations(name, short_code)')
      .order('session_date', { ascending: false });

    // Get payouts for this employee
    const { data: payouts } = await db.from('commission_payouts')
      .select('session_id, payout_amount')
      .eq('employee_id', employeeId);
    const payoutMap = {};
    (payouts || []).forEach(p => { payoutMap[p.session_id] = Number(p.payout_amount); });

    let results = (sessions || [])
      .filter(s => sessionIds.includes(s.id))
      .map(s => {
        const computed = this.computeSession(s);
        return {
          session_id: s.id,
          session_date: s.session_date,
          shift: s.shift,
          location: s.locations?.short_code || s.locations?.name || '',
          target_rpa: s.target_rpa,
          actual_rpa: s.actual_rpa,
          attendance: s.attendance,
          is_qualifying: computed.isQualifying,
          pool: computed.pool,
          payout: payoutMap[s.id] || 0,
          shares: shareMap[s.id] || 1,
          status: s.status
        };
      });

    if (startDate) results = results.filter(r => r.session_date >= startDate);
    if (endDate) results = results.filter(r => r.session_date <= endDate);

    return results;
  },

  async getQualifyingSessionPct(employeeId) {
    const { data: shares } = await db.from('session_shares').select('session_id').eq('employee_id', employeeId);
    const total = (shares || []).length;
    if (total === 0) return { total: 0, qualifying: 0, pct: 0 };
    const { data: payouts } = await db.from('commission_payouts').select('session_id').eq('employee_id', employeeId);
    const qualifying = new Set((payouts || []).map(p => p.session_id)).size;
    return { total, qualifying, pct: Math.round((qualifying / total) * 100) };
  },

  async getMaxReferralEarnings() {
    const bonuses = await this.getReferralBonuses();
    return bonuses.reduce((sum, b) => sum + Number(b.bonus_amount), 0);
  },

  // ---- Tiers ----
  async getTierTitles() {
    const { data, error } = await db.from('tier_titles').select('*').order('ordinal');
    if (error) throw error;
    return data;
  },

  async upsertTierTitle(tier) {
    const { data, error } = await db.from('tier_titles').upsert(tier).select().single();
    if (error) throw error;
    return data;
  },

  async deleteTierTitle(id) {
    const { error } = await db.from('tier_titles').delete().eq('id', id);
    if (error) throw error;
  },

  async getEmployeeTier(employeeId) {
    const { data, error } = await db.rpc('get_employee_tier', { p_employee_id: employeeId });
    if (error) throw error;
    return data && data[0];
  },

  // ---- Nicknames ----
  async getEmployeeNickname(employeeId) {
    const { data, error } = await db.from('nicknames')
      .select('nickname')
      .eq('assigned_to', employeeId)
      .maybeSingle();
    if (error) throw error;
    return data?.nickname || null;
  },

  async checkNickname(employeeId) {
    const { data, error } = await db.rpc('assign_nickname_if_eligible', { p_employee_id: employeeId });
    if (error) throw error;
    return data;
  },

  async rerollNickname(employeeId) {
    const { data, error } = await db.rpc('reroll_nickname', { p_employee_id: employeeId });
    if (error) throw error;
    return data;
  },

  // ---- Referrals ----
  async getReferralBonuses() {
    const { data, error } = await db.from('referral_bonuses').select('*').order('id');
    if (error) throw error;
    return data;
  },

  async upsertReferralBonus(bonus) {
    const { data, error } = await db.from('referral_bonuses').upsert(bonus).select().single();
    if (error) throw error;
    return data;
  },

  async submitReferral(referrerId, name, email, phone) {
    const { data, error } = await db.from('referral_submissions').insert({
      referrer_id: referrerId,
      referral_name: name,
      referral_email: email,
      referral_phone: phone
    }).select().single();
    if (error) throw error;
    return data;
  },

  async getReferralSubmissions(referrerId) {
    let q = db.from('referral_submissions').select('*').order('created_at', { ascending: false });
    if (referrerId) q = q.eq('referrer_id', referrerId);
    const { data, error } = await q;
    if (error) throw error;
    return data;
  },

  async getReferralPayouts(referrerId) {
    const { data, error } = await db.from('referral_payouts')
      .select('*, employees!referral_payouts_referred_id_fkey(first_name, last_name), referral_bonuses(description)')
      .eq('referrer_id', referrerId)
      .order('earned_at', { ascending: false });
    if (error) throw error;
    return data;
  },

  // ---- Profiles / Login Tracking ----
  async getProfile(profileId) {
    const { data, error } = await db.from('profiles').select('*').eq('id', profileId).single();
    if (error) throw error;
    return data;
  },

  async getLeaderboard() {
    const { data, error } = await db.from('profiles')
      .select('id, display_name, login_count, current_streak, longest_streak, employee_id')
      .not('employee_id', 'is', null)
      .order('login_count', { ascending: false });
    if (error) throw error;
    return data;
  },

  // ---- Pay Period Report ----
  async getPayPeriodReport(startDate, endDate) {
    const { data, error } = await db.rpc('get_pay_period_report', {
      p_start: startDate,
      p_end: endDate
    });
    if (error) throw error;
    return data;
  },

  // ---- Computed session fields ----
  computeSession(session) {
    const threshold = session.target_rpa || 0;
    const isQualifying = session.actual_rpa != null && session.actual_rpa > threshold;
    const pool = isQualifying
      ? Math.round((session.actual_rpa - threshold) * session.attendance * session.comm_rate * 100) / 100
      : 0;
    return { threshold, isQualifying, pool };
  }
};
