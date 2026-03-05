-- Vanguard Bingo Commission Tracker - Seed Data
-- Run this THIRD in Supabase SQL Editor (after schema.sql and rpc-functions.sql)

-- ============================================================
-- LOCATIONS
-- ============================================================

INSERT INTO locations (name, short_code) VALUES
  ('Santa Clara', 'SC'),
  ('Redwood City', 'RWC');

-- ============================================================
-- TIER TITLES
-- ============================================================

INSERT INTO tier_titles (title, min_cumulative_commission, ordinal, bonus_amount) VALUES
  ('Rookie',        0,       1, 0),
  ('Bronze',        250,     2, 0),
  ('Silver',        750,     3, 0),
  ('Gold',          1500,    4, 0),
  ('Platinum',      3000,    5, 50),
  ('Diamond',       6000,    6, 100),
  ('Hall of Famer', 10000,   7, 200);

-- ============================================================
-- REFERRAL BONUSES
-- ============================================================

INSERT INTO referral_bonuses (trigger_type, trigger_value, bonus_amount, description) VALUES
  ('tier_reached', 'Bronze',        25,  'Referral bonus when recruit reaches Bronze'),
  ('tier_reached', 'Silver',        50,  'Referral bonus when recruit reaches Silver'),
  ('tier_reached', 'Gold',          75,  'Referral bonus when recruit reaches Gold'),
  ('tier_reached', 'Platinum',      100, 'Referral bonus when recruit reaches Platinum'),
  ('tier_reached', 'Diamond',       150, 'Referral bonus when recruit reaches Diamond'),
  ('tier_reached', 'Hall of Famer', 250, 'Referral bonus when recruit reaches Hall of Famer');

-- ============================================================
-- NICKNAMES (200+ pool)
-- ============================================================

INSERT INTO nicknames (nickname) VALUES
  ('The Closer'),
  ('Night Owl'),
  ('Money Machine'),
  ('Flash King'),
  ('Flash Queen'),
  ('Maverick'),
  ('Lucky Seven'),
  ('Hustler'),
  ('Card Shark'),
  ('Big Spender'),
  ('Bingo Boss'),
  ('The Natural'),
  ('High Roller'),
  ('The Phantom'),
  ('Golden Touch'),
  ('The Shark'),
  ('Paper Trail'),
  ('Hot Hand'),
  ('The Ace'),
  ('The Dynamo'),
  ('Iron Will'),
  ('Quick Draw'),
  ('Steady Eddie'),
  ('The Rock'),
  ('Big Ticket'),
  ('Silent Storm'),
  ('The Anchor'),
  ('Number One'),
  ('Double Down'),
  ('All In'),
  ('First Call'),
  ('Legend'),
  ('Crown Royal'),
  ('Grinder'),
  ('Thunder'),
  ('The Captain'),
  ('Top Shelf'),
  ('Cash Flow'),
  ('The Catalyst'),
  ('Game Changer'),
  ('Power Play'),
  ('Main Event'),
  ('Show Time'),
  ('The Franchise'),
  ('MVP'),
  ('Jackpot'),
  ('Full House'),
  ('Running Hot'),
  ('On Fire'),
  ('Unstoppable'),
  ('Goose'),
  ('Top Gun'),
  ('Iceman'),
  ('Viper'),
  ('Jester'),
  ('Rampage'),
  ('Blitz'),
  ('Nitro'),
  ('Turbo'),
  ('Renegade'),
  ('Wildcard'),
  ('Clutch'),
  ('Ace High'),
  ('Bullseye'),
  ('Sniper'),
  ('Spartan'),
  ('Titan'),
  ('Valkyrie'),
  ('Raptor'),
  ('Phoenix'),
  ('Blaze'),
  ('Inferno'),
  ('Cyclone'),
  ('Tornado'),
  ('Hurricane'),
  ('Bolt'),
  ('Rocket'),
  ('Comet'),
  ('Meteor'),
  ('Nova'),
  ('Cobra'),
  ('Panther'),
  ('Falcon'),
  ('Hawk'),
  ('Eagle'),
  ('Wolfpack'),
  ('Alpha'),
  ('Omega'),
  ('Apex'),
  ('Summit'),
  ('Atlas'),
  ('Hercules'),
  ('Apollo'),
  ('Athena'),
  ('Zeus'),
  ('Odin'),
  ('Thor'),
  ('Loki'),
  ('Freya'),
  ('Helios'),
  ('Shadow'),
  ('Ghost'),
  ('Specter'),
  ('Wraith'),
  ('Phantom'),
  ('Venom'),
  ('Sting'),
  ('Fang'),
  ('Claw'),
  ('Talon'),
  ('Saber'),
  ('Blade'),
  ('Dagger'),
  ('Lance'),
  ('Arrow'),
  ('Shield'),
  ('Fortress'),
  ('Rampart'),
  ('Bastion'),
  ('Citadel'),
  ('Storm'),
  ('Tempest'),
  ('Gale'),
  ('Breeze'),
  ('Zephyr'),
  ('Flint'),
  ('Steel'),
  ('Chrome'),
  ('Titanium'),
  ('Platinum'),
  ('Diamond'),
  ('Emerald'),
  ('Ruby'),
  ('Sapphire'),
  ('Topaz'),
  ('Onyx'),
  ('Obsidian'),
  ('Jet'),
  ('Slate'),
  ('Marble'),
  ('Dynamo'),
  ('Magnet'),
  ('Voltage'),
  ('Amp'),
  ('Watt'),
  ('Pixel'),
  ('Glitch'),
  ('Byte'),
  ('Data'),
  ('Code'),
  ('Neon'),
  ('Prism'),
  ('Spectrum'),
  ('Aura'),
  ('Halo'),
  ('Echo'),
  ('Reverb'),
  ('Sonic'),
  ('Bass'),
  ('Tempo'),
  ('Rhythm'),
  ('Groove'),
  ('Vibe'),
  ('Pulse'),
  ('Beat'),
  ('Ace'),
  ('Deuce'),
  ('Trey'),
  ('Joker'),
  ('Wild'),
  ('Bankroll'),
  ('Bonus'),
  ('Windfall'),
  ('Payday'),
  ('Fortune'),
  ('Trailblazer'),
  ('Pioneer'),
  ('Scout'),
  ('Ranger'),
  ('Pathfinder'),
  ('Firecracker'),
  ('Sparkplug'),
  ('Hotshot'),
  ('Sharpshooter'),
  ('Deadshot'),
  ('Ironside'),
  ('Broadside'),
  ('Cannonball'),
  ('Torpedo'),
  ('Missile'),
  ('Caliber'),
  ('Gauge'),
  ('Diesel'),
  ('Piston'),
  ('Crankshaft'),
  ('Redline'),
  ('Overdrive'),
  ('Horsepower'),
  ('Torque'),
  ('Nitrous'),
  ('Riptide'),
  ('Tsunami'),
  ('Monsoon'),
  ('Avalanche'),
  ('Landslide'),
  ('Afterburner'),
  ('Jetstream'),
  ('Tailwind'),
  ('Crosswind'),
  ('Headwind'),
  ('Blackjack'),
  ('Roulette'),
  ('High Stakes'),
  ('Ante Up'),
  ('Chip Leader');

-- ============================================================
-- RPA DEFAULTS
-- ============================================================

-- Santa Clara
INSERT INTO rpa_defaults (location_id, day_of_week, shift, target_rpa)
SELECT l.id, d.dow, d.shift, d.trpa
FROM locations l
CROSS JOIN (VALUES
  (0, 'AM', 540.00),   -- Sunday AM
  (0, 'PM', 441.00),   -- Sunday PM
  (1, 'PM', 651.00),   -- Monday PM
  (5, 'PM', 589.00),   -- Friday PM
  (6, 'AM', 544.00),   -- Saturday AM
  (6, 'PM', 441.00)    -- Saturday PM
) AS d(dow, shift, trpa)
WHERE l.short_code = 'SC';

-- Redwood City
INSERT INTO rpa_defaults (location_id, day_of_week, shift, target_rpa)
SELECT l.id, d.dow, d.shift, d.trpa
FROM locations l
CROSS JOIN (VALUES
  (2, 'PM', 459.00),   -- Tuesday PM
  (3, 'PM', 468.00),   -- Wednesday PM
  (4, 'PM', 479.00)    -- Thursday PM
) AS d(dow, shift, trpa)
WHERE l.short_code = 'RWC';

-- ============================================================
-- EMPLOYEES (from Vanguard staff roster)
-- ============================================================

INSERT INTO employees (first_name, last_name, employee_code, position, position2, email, cell_phone, birth_month) VALUES
  ('Samantha', 'Alcazar', '20275', 'Bingo Opener', 'Flash Runner', 'samanthaymanitas@gmail.com', '650-630-3227', 1),
  ('Esther', 'Alvarez', '20292', 'Bingo Caller', 'Flash Runner', 'ealvarez5672@gmail.com', '805-717-7311', 11),
  ('Paolo', 'Anaya Alvarez', '20255', 'Bingo Caller', 'Flash Runner', 'italianmmiv@gmail.com', '408-614-1495', 5),
  ('Tatiana', 'Andrade', '20311', 'Bingo Caller', NULL, 'tlandrade37@gmail.com', '408-590-6555', 11),
  ('Sagit', 'Andrews', '20079', 'Bingo Manager', NULL, 'sandrews@scvanguard.org', NULL, 2),
  ('Rachel', 'Andrews', '20094', 'Bingo Manager', NULL, 'randrews@scvanguard.org', '760-274-3711', 7),
  ('Rebecca', 'Andrews', '20168', 'Bingo Caller', 'Flash Runner', 'beckythesoccergirl13@gmail.com', '408-701-7579', 1),
  ('Andrea', 'Andrus', '20236', 'Flash Runner', NULL, 'andrea.adams07@gmail.com', '864-349-6829', 4),
  ('Paula', 'Antonelli', '20247', 'Paymaster', 'Bingo Caller', 'paula.antonelli@gmail.com', '650-743-9031', 9),
  ('Gabriela', 'Arreola Tinajero', '20256', 'Flash Runner', NULL, 'gabyarreola92@gmail.com', '408-714-9195', 12),
  ('Cindy', 'Bejar', '20286', 'Flash Runner', NULL, 'cindybejar@yahoo.com', NULL, 6),
  ('Sakie', 'Belluscio', '20061', 'Flash Runner', NULL, 'sakie@wasabihaus.com', '720-352-6887', 7),
  ('Carolyn', 'Belluscio', '20242', 'Flash Runner', NULL, 'carolynbelluscio1@gmail.com', '719-352-6222', 5),
  ('Kristen', 'Burbridge', '20235', 'Flash Manager', 'Flash Runner', 'alphaf@aol.com', '408-807-3737', 9),
  ('Sarah', 'Bylsma', '20207', 'Flash Runner', NULL, 'smbylsma@gmail.com', '408-802-6833', 10),
  ('Stephanie', 'Charekian', '20305', 'Flash Runner', NULL, 'stephaniecharekian@gmail.com', '669-262-0610', 12),
  ('Rhojadin', 'Corpuz', '20272', 'Flash Runner', NULL, 'corpuzrhojadin@gmail.com', '408-839-1373', 11),
  ('Gina', 'Costa', '20096', 'Flash Manager', 'Bingo Caller', 'ggcosta@comcast.net', NULL, 5),
  ('James', 'Cunha', '20080', 'Paymaster', 'Bingo Caller', 'jmscunha6@gmail.com', NULL, 3),
  ('Charles', 'Dacon', '20300', 'Flash Runner', NULL, 'charlesdacon@icloud.com', '669-214-5874', 9),
  ('Nicole', 'Damon', '20274', 'Flash Runner', NULL, 'nicoled20022002@yahoo.com', '209-779-4993', 6),
  ('Ian', 'Dutra', '20193', 'Flash Runner', NULL, 'ianddutra02@gmail.com', '510-600-8739', 5),
  ('Cody', 'Fouche', '20277', 'Bingo Caller', 'Flash Runner', 'codygfouche@gmail.com', '503-801-1854', 8),
  ('Savannah', 'Gomez', '20251', 'Flash Manager', 'Flash Runner', 'savannahgomez82@gmail.com', '650-430-2832', 11),
  ('Madyson', 'Gross', '20082', 'Flash Runner', NULL, 'madysongross99@gmail.com', NULL, 9),
  ('Shelly', 'Gross', '20081', 'Bingo Manager', NULL, 'gshelly@scvanguard.org', '408-202-0282', 2),
  ('Nathaniel', 'Guzman-Gonzalez', '20287', 'Flash Runner', NULL, 'nathanroyce2006@gmail.com', '310-974-0569', 5),
  ('Amanda', 'Howard', '20313', 'Flash Runner', NULL, 'ajhoward57@gmail.com', '408-841-2353', 4),
  ('Rita', 'Iosia', '20266', 'Flash Runner', NULL, 'r_iosia@outlook.com', '650-834-2805', 1),
  ('Ilda', 'Jeronimo-Silva', '20131', 'Bingo Opener', 'Paymaster', 'ildajas@yahoo.com', '408-890-8350', 2),
  ('Ramandeep', 'Kaur', '20319', 'Flash Runner', NULL, 'ramandeepr1996@yahoo.com', '925-364-1732', 8),
  ('Abygail-Dawn', 'Lan', '20289', 'Flash Runner', NULL, 'abygaildawn@gmail.com', '650-454-5228', 4),
  ('Nathan', 'Lee', '20265', 'Flash Runner', NULL, 'nategai88@gmail.com', '408-748-4887', 6),
  ('Lisa', 'Maldonado', '20317', 'Flash Runner', NULL, 'llisa0214@gmail.com', '408-835-8088', 12),
  ('Wayne', 'Mezinis', '20085', 'Bingo Caller', 'Flash Manager', 'waynemezinis@gmail.com', NULL, 1),
  ('Donovan', 'Moses-Batson', '20156', 'Flash Runner', NULL, 'd.mosesbatson2002@gmail.com', NULL, 1),
  ('Virginia', 'Parker', '20072', 'Flash Runner', NULL, 'vparker555@hotmail.com', NULL, 8),
  ('Natalia', 'Perfetto', '20316', 'Bingo Opener', NULL, 'natperfetto@gmail.com', '408-455-5336', 9),
  ('James', 'Poulson', '20270', 'Flash Runner', NULL, 'jd_poulson@yahoo.com', '408-921-3523', 4),
  ('Ruth', 'Powell', '20237', 'Flash Runner', NULL, 'rpruthie@aol.com', '408-489-2237', 1),
  ('Noah Silvestre', 'Rojas', '20248', 'Flash Runner', NULL, 'noah.rojas@sjsu.edu', '408-472-8834', 3),
  ('Alonso', 'Rojas', '20315', 'Flash Runner', NULL, 'alonsorojasbusiness@gmail.com', '408-828-3248', 6),
  ('Claudia', 'Romero', '20318', 'Flash Runner', NULL, 'clauromeror@yahoo.com', '408-514-8598', 6),
  ('Nancy', 'Scott', '20073', 'Paymaster', NULL, 'hinojon@sutterhealth.org', NULL, 1),
  ('Iraina', 'Sheffie', '20304', 'Flash Runner', NULL, 'isheffie2022@icloud.com', '669-258-6320', 9),
  ('Justin', 'Todd', '20297', 'Flash Runner', NULL, 'jt.stuff2113@gmail.com', '408-489-6448', 3),
  ('Vylam', 'Tran', '20291', 'Flash Runner', NULL, 'lambert_tran95@yahoo.com', '408-933-8989', 12),
  ('Melyssa', 'Walker Martinez', '20301', 'Flash Runner', NULL, 'melyssanmartinez@gmail.com', '310-601-6854', 9),
  ('Doris', 'Zebroski', '20253', 'Flash Runner', NULL, 'dorisnails@sbcglobal.net', '650-906-7007', 4),
  ('Thao', 'Nguyen', '20320', 'Flash Runner', NULL, 'poppy02thao@gmail.com', '408-838-8147', 2),
  ('Chon', 'Scott', 'NEW-01', 'Flash Runner', NULL, NULL, NULL, NULL),
  ('Madeleine', 'Ernst', 'NEW-02', 'Flash Runner', NULL, NULL, NULL, NULL),
  ('Collin', 'Goetowski', 'NEW-03', 'Flash Runner', NULL, NULL, NULL, NULL),
  ('Esteban', 'Cisneros', 'NEW-04', 'Flash Runner', NULL, NULL, NULL, NULL),
  ('Hilaria', 'Flores', 'NEW-05', 'Flash Runner', NULL, NULL, NULL, NULL),
  ('Kaylyn', 'Sangston', 'NEW-06', 'Flash Runner', NULL, NULL, NULL, NULL),
  ('Tim', 'Aslan', 'NEW-07', 'Flash Runner', NULL, NULL, NULL, NULL);

-- ============================================================
-- ADMIN PROFILES (password: admin123)
-- ============================================================

INSERT INTO profiles (display_name, email, password_hash, role) VALUES
  ('Admin', 'admin@vanguard.com', crypt('admin123', gen_salt('bf')), 'admin'),
  ('Andrew', 'andrew@frontiergamingsystems.com', crypt('admin123', gen_salt('bf')), 'admin'),
  ('Brandon', 'brandon@frontiergamingsystems.com', crypt('admin123', gen_salt('bf')), 'admin');

-- ============================================================
-- DEMO EMPLOYEE PROFILES (password: demo123)
-- ============================================================

INSERT INTO profiles (display_name, email, password_hash, role, employee_id, login_count, current_streak, longest_streak)
SELECT
  e.first_name || ' ' || e.last_name,
  e.email,
  crypt('demo123', gen_salt('bf')),
  'employee',
  e.id,
  5,
  1,
  3
FROM employees e
WHERE e.email IN (
  'randrews@scvanguard.org',
  'gshelly@scvanguard.org',
  'sandrews@scvanguard.org',
  'waynemezinis@gmail.com',
  'samanthaymanitas@gmail.com',
  'paula.antonelli@gmail.com',
  'ggcosta@comcast.net',
  'alphaf@aol.com'
);

-- ============================================================
-- REAL SESSION DATA (from Vanguard spreadsheet Nov 2025 - Mar 2026)
-- ============================================================

DO $$
DECLARE
  v_sc UUID;
  v_rwc UUID;
  v_sid UUID;
  v_eid UUID;
BEGIN
  SELECT id INTO v_sc FROM locations WHERE short_code = 'SC';
  SELECT id INTO v_rwc FROM locations WHERE short_code = 'RWC';

  -- 2025-11-04 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-04', 'PM', 2, 459.38, 462.0, 110, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Stephanie' AND last_name = 'Charekian';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 43.23, 3.33);
  END IF;

  -- 2025-11-05 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-05', 'PM', 3, 467.62, 555.0, 114, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Melyssa' AND last_name = 'Walker Martinez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Stephanie' AND last_name = 'Charekian';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Lisa' AND last_name = 'Maldonado';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1494.2, 124.52);
  END IF;

  -- 2025-11-06 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-06', 'PM', 4, 478.95, 559.0, 152, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Melyssa' AND last_name = 'Walker Martinez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1825.14, 152.09);
  END IF;

  -- 2025-11-07 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-07', 'PM', 5, 588.54, 535.16, 252, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-08 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-08', 'AM', 6, 543.84, 479.62, 309, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-08 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-08', 'PM', 6, 441.0, 361.72, 241, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-09 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-09', 'AM', 0, 539.72, 567.57, 309, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gabriela' AND last_name = 'Arreola Tinajero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 1290.85, 80.68);
  END IF;

  -- 2025-11-09 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-09', 'PM', 0, 441.0, 410.2, 229, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-10 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-10', 'PM', 1, 651.0, 514.44, 290, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-11 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-11', 'PM', 2, 459.38, 498.28, 119, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Melyssa' AND last_name = 'Walker Martinez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 694.36, 57.86);
  END IF;

  -- 2025-11-12 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-12', 'PM', 3, 467.62, 544.01, 112, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Stephanie' AND last_name = 'Charekian';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Lisa' AND last_name = 'Maldonado';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1283.35, 106.95);
  END IF;

  -- 2025-11-13 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-13', 'PM', 4, 478.95, 482.12, 112, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Lisa' AND last_name = 'Maldonado';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 53.26, 4.1);
  END IF;

  -- 2025-11-14 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-14', 'PM', 5, 588.54, 577.85, 258, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-15 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-15', 'AM', 6, 543.84, 564.75, 301, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sakie' AND last_name = 'Belluscio';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 944.09, 59.01);
  END IF;

  -- 2025-11-15 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-15', 'PM', 6, 441.0, 413.92, 225, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-16 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-16', 'AM', 0, 539.72, 518.0, 311, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-16 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-16', 'PM', 0, 441.0, 443.58, 268, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 13.5, 103.72, 3.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Stephanie' AND last_name = 'Charekian';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 103.72, 7.68);
  END IF;

  -- 2025-11-17 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-17', 'PM', 1, 651.0, 546.52, 373, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-22 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-22', 'AM', 6, 543.84, 494.76, 238, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-22 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-22', 'PM', 6, 441.0, 609.4, 231, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 16.0, 5835.06, 182.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 16.0, 5835.06, 182.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5835.06, 364.69);
  END IF;

  -- 2025-11-23 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-23', 'AM', 0, 539.72, 418.66, 268, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-23 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-23', 'PM', 0, 441.0, 539.9, 255, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.5, 3782.92, 130.45);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 3782.92, 260.89);
  END IF;

  -- 2025-11-24 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-24', 'PM', 1, 651.0, 606.0, 347, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-25 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-25', 'PM', 2, 459.38, 474.58, 180, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Stephanie' AND last_name = 'Charekian';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 410.4, 31.57);
  END IF;

  -- 2025-11-26 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-11-26', 'PM', 3, 467.62, 572.61, 142, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 10.5, 2236.29, 106.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.5, 2236.29, 212.98);
  END IF;

  -- 2025-11-28 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-28', 'PM', 5, 527.0, 578.0, 471, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3603.15, 200.18);
  END IF;

  -- 2025-11-29 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-29', 'AM', 6, 543.84, 395.0, 275, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-29 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-29', 'PM', 6, 441.0, 562.76, 243, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.5, 4438.15, 153.04);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 4438.15, 306.08);
  END IF;

  -- 2025-11-30 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-30', 'AM', 0, 539.72, 536.6, 209, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-11-30 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-11-30', 'PM', 0, 441.0, 446.57, 197, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 16.0, 164.59, 5.14);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 16.0, 164.59, 5.14);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 164.59, 10.29);
  END IF;

  -- 2025-12-01 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-01', 'PM', 1, 605.0, 647.19, 323, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2044.11, 127.76);
  END IF;

  -- 2025-12-03 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-12-03', 'PM', 3, 467.62, 566.44, 113, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1675.0, 152.27);
  END IF;

  -- 2025-12-04 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-12-04', 'PM', 4, 478.95, 518.56, 138, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 11.5, 819.93, 35.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.5, 11.5, 819.93, 106.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.5, 819.93, 71.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 11.5, 819.93, 35.65);
  END IF;

  -- 2025-12-05 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-05', 'PM', 5, 560.0, 658.72, 270, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 3998.16, 222.12);
  END IF;

  -- 2025-12-06 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-06', 'AM', 6, 441.0, 554.6, 191, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sakie' AND last_name = 'Belluscio';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 3254.64, 232.47);
  END IF;

  -- 2025-12-07 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-07', 'AM', 0, 441.0, 467.0, 242, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gabriela' AND last_name = 'Arreola Tinajero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 943.8, 67.41);
  END IF;

  -- 2025-12-07 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-07', 'PM', 0, 544.0, 456.0, 279, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-12-08 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-08', 'PM', 1, 605.0, 598.0, 278, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-12-12 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-12', 'PM', 5, 560.0, 571.2, 287, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 18.5, 482.16, 13.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.5, 482.16, 26.06);
  END IF;

  -- 2025-12-14 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-14', 'AM', 0, 441.0, 511.0, 244, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 13.5, 2562.0, 94.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gabriela' AND last_name = 'Arreola Tinajero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2562.0, 189.78);
  END IF;

  -- 2025-12-14 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-14', 'PM', 0, 544.0, 488.9, 303, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Vylam' AND last_name = 'Tran';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;

  -- 2025-12-15 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-15', 'PM', 1, 605.0, 561.0, 314, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-12-17 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-12-17', 'PM', 3, 467.62, 501.88, 86, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Melyssa' AND last_name = 'Walker Martinez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Stephanie' AND last_name = 'Charekian';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Madeleine' AND last_name = 'Ernst';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 441.95, 36.83);
  END IF;

  -- 2025-12-19 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-19', 'PM', 5, 560.0, 640.2, 296, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 3560.88, 222.56);
  END IF;

  -- 2025-12-21 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-21', 'AM', 0, 441.0, 500.39, 270, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2405.29, 160.35);
  END IF;

  -- 2025-12-21 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-21', 'PM', 0, 544.0, 503.79, 262, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;

  -- 2025-12-22 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-22', 'PM', 1, 605.0, 654.82, 340, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 2540.82, 158.8);
  END IF;

  -- 2025-12-23 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2025-12-23', 'PM', 2, 459.38, 591.06, 133, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Madeleine' AND last_name = 'Ernst';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 2627.02, 238.82);
  END IF;

  -- 2025-12-26 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-26', 'PM', 5, 560.0, 538.47, 379, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2025-12-27 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-27', 'AM', 6, 441.0, 510.04, 275, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kaylyn' AND last_name = 'Sangston';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.0, 2847.9, 219.07);
  END IF;

  -- 2025-12-28 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-28', 'AM', 0, 441.0, 470.73, 212, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.25);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.25, 14.25, 945.41, 16.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gabriela' AND last_name = 'Arreola Tinajero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 945.41, 66.34);
  END IF;

  -- 2025-12-29 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2025-12-29', 'PM', 1, 590.0, 627.0, 484, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Madeleine' AND last_name = 'Ernst';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2686.2, 158.01);
  END IF;

  -- 2026-01-02 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-02', 'PM', 5, 560.0, 581.0, 330, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.0, 1039.5, 34.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.0, 1039.5, 34.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kaylyn' AND last_name = 'Sangston';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1039.5, 69.3);
  END IF;

  -- 2026-01-03 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-03', 'AM', 6, 544.0, 503.72, 318, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-01-03 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-03', 'PM', 6, 544.0, 443.3, 273, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kaylyn' AND last_name = 'Sangston';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;

  -- 2026-01-04 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-04', 'PM', 0, 544.0, 416.87, 280, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kaylyn' AND last_name = 'Sangston';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;

  -- 2026-01-05 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-05', 'PM', 1, 590.0, 685.23, 244, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3485.42, 232.36);
  END IF;

  -- 2026-01-06 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-01-06', 'PM', 2, 459.38, 499.01, 118, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Madeleine' AND last_name = 'Ernst';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 701.45, 63.77);
  END IF;

  -- 2026-01-07 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-01-07', 'PM', 3, 467.62, 516.68, 135, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Melyssa' AND last_name = 'Walker Martinez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kaylyn' AND last_name = 'Sangston';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 10.0, 993.46, 99.35);
  END IF;

  -- 2026-01-08 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-01-08', 'PM', 4, 478.95, 566.77, 121, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.75);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.75, 11.75, 1593.93, 101.74);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kaylyn' AND last_name = 'Sangston';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.75, 1593.93, 135.65);
  END IF;

  -- 2026-01-09 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-09', 'PM', 5, 560.0, 620.44, 273, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.5, 2475.02, 79.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2475.02, 159.68);
  END IF;

  -- 2026-01-10 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-10', 'AM', 6, 544.0, 462.27, 250, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-01-10 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-10', 'PM', 6, 544.0, 421.93, 310, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-01-11 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-11', 'AM', 0, 544.0, 509.0, 291, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-01-12 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-12', 'PM', 1, 590.0, 554.18, 266, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-01-15 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-01-15', 'PM', 4, 478.95, 624.21, 104, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 2266.06, 188.84);
  END IF;

  -- 2026-01-19 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-19', 'PM', 1, 590.0, 669.85, 427, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5114.39, 319.65);
  END IF;

  -- 2026-01-25 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-25', 'PM', 0, 544.0, 500.23, 286, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;

  -- 2026-01-26 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-26', 'PM', 1, 590.0, 601.88, 311, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tim' AND last_name = 'Aslan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 554.2, 36.95);
  END IF;

  -- 2026-01-30 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-30', 'PM', 5, 560.0, 677.63, 302, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 17.5, 5328.64, 152.25);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 5328.64, 304.49);
  END IF;

  -- 2026-01-31 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-31', 'AM', 6, 510.0, 545.0, 304, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 1596.0, 106.4);
  END IF;

  -- 2026-01-31 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-01-31', 'PM', 6, 450.0, 499.08, 318, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.0, 2341.12, 83.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.0, 2341.12, 83.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 2341.12, 167.22);
  END IF;

  -- 2026-02-01 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-01', 'AM', 0, 510.0, 569.72, 325, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Andrea' AND last_name = 'Andrus';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.5, 2911.35, 93.91);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gabriela' AND last_name = 'Arreola Tinajero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.5, 2911.35, 93.91);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.5, 2911.35, 93.91);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.5, 2911.35, 93.91);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.5, 2911.35, 93.91);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tim' AND last_name = 'Aslan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2911.35, 187.83);
  END IF;

  -- 2026-02-01 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-01', 'PM', 0, 450.0, 514.64, 293, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 13.5, 2840.93, 105.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 2840.93, 210.44);
  END IF;

  -- 2026-02-02 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-02', 'PM', 1, 590.0, 620.3, 304, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tim' AND last_name = 'Aslan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 1381.68, 81.28);
  END IF;

  -- 2026-02-06 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-06', 'PM', 5, 560.0, 687.27, 263, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Collin' AND last_name = 'Goetowski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.0, 5020.8, 313.8);
  END IF;

  -- 2026-02-07 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-07', 'AM', 6, 510.0, 539.0, 252, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 16.5, 1096.2, 33.22);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sakie' AND last_name = 'Belluscio';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Alonso' AND last_name = 'Rojas';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 16.5, 1096.2, 66.44);
  END IF;

  -- 2026-02-07 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-07', 'PM', 6, 450.0, 494.0, 260, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 12.5, 1716.0, 68.64);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.5, 1716.0, 137.28);
  END IF;

  -- 2026-02-08 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-08', 'AM', 0, 510.0, 544.91, 230, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.0, 1204.39, 86.03);
  END IF;

  -- 2026-02-08 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-08', 'PM', 0, 450.0, 468.38, 207, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 13.5, 570.7, 21.14);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 13.5, 570.7, 42.27);
  END IF;

  -- 2026-02-09 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-09', 'PM', 1, 590.0, 557.93, 320, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-02-10 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-02-10', 'PM', 2, 459.38, 514.0, 142, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1163.41, 105.76);
  END IF;

  -- 2026-02-11 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-02-11', 'PM', 3, 467.62, 484.0, 156, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 383.29, 34.84);
  END IF;

  -- 2026-02-12 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-02-12', 'PM', 4, 478.95, 542.27, 162, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 1538.68, 139.88);
  END IF;

  -- 2026-02-13 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-13', 'PM', 5, 560.0, 599.49, 338, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 17.0, 2002.14, 58.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 17.0, 2002.14, 58.89);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.0, 2002.14, 117.77);
  END IF;

  -- 2026-02-14 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-14', 'AM', 6, 510.0, 440.0, 339, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-02-14 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-14', 'PM', 6, 450.0, 444.28, 249, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
  END IF;

  -- 2026-02-15 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-15', 'PM', 0, 450.0, 496.0, 306, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.5, 2111.4, 72.81);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.5, 2111.4, 72.81);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.5, 2111.4, 72.81);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Hilaria' AND last_name = 'Flores';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.5, 2111.4, 145.61);
  END IF;

  -- 2026-02-16 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-16', 'PM', 1, 590.0, 669.23, 432, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tim' AND last_name = 'Aslan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 18.0, 5134.1, 285.23);
  END IF;

  -- 2026-02-17 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-02-17', 'PM', 2, 459.38, 500.79, 156, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 968.99, 88.09);
  END IF;

  -- 2026-02-18 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-02-18', 'PM', 3, 467.62, 529.0, 119, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Lisa' AND last_name = 'Maldonado';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 12.0, 1095.63, 91.3);
  END IF;

  -- 2026-02-19 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-02-19', 'PM', 4, 478.95, 488.5, 138, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rebecca' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Doris' AND last_name = 'Zebroski';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 197.69, 17.97);
  END IF;

  -- 2026-02-20 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-20', 'PM', 5, 560.0, 597.1, 352, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 17.5, 1958.88, 55.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gabriela' AND last_name = 'Arreola Tinajero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Chon' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 17.5, 1958.88, 111.94);
  END IF;

  -- 2026-02-22 AM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-22', 'AM', 0, 510.0, 551.52, 382, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.5, 2379.1, 76.75);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nancy' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gabriela' AND last_name = 'Arreola Tinajero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Amanda' AND last_name = 'Howard';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.5, 2379.1, 153.49);
  END IF;

  -- 2026-02-22 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-22', 'PM', 0, 450.0, 456.0, 284, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 14.25, 255.6, 8.97);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathaniel' AND last_name = 'Guzman-Gonzalez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.75);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.75, 14.25, 255.6, 13.45);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Tatiana' AND last_name = 'Andrade';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 14.25, 255.6, 17.94);
  END IF;

  -- 2026-02-23 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-23', 'PM', 1, 590.0, 497.8, 437, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-02-25 PM RWC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_rwc, '2026-02-25', 'PM', 3, 467.62, 482.0, 156, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Shelly' AND last_name = 'Gross';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nicole' AND last_name = 'Damon';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Savannah' AND last_name = 'Gomez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Abygail-Dawn' AND last_name = 'Lan';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cindy' AND last_name = 'Bejar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Chon' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 11.0, 336.49, 30.59);
  END IF;

  -- 2026-02-27 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-27', 'PM', 5, 560.0, 628.0, 282, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.0, 2876.4, 95.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.0, 2876.4, 95.88);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rhojadin' AND last_name = 'Corpuz';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Virginia' AND last_name = 'Parker';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ruth' AND last_name = 'Powell';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esteban' AND last_name = 'Cisneros';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Chon' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 2876.4, 191.76);
  END IF;

  -- 2026-02-28 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-02-28', 'PM', 6, 450.0, 530.0, 252, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Sagit' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.0, 3024.0, 100.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Samantha' AND last_name = 'Alcazar';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.0, 3024.0, 100.8);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ian' AND last_name = 'Dutra';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Nathan' AND last_name = 'Lee';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Justin' AND last_name = 'Todd';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.0, 3024.0, 201.6);
  END IF;

  -- 2026-03-01 AM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-03-01', 'AM', 0, 510.0, 495.24, 320, 0.15, 'completed')
  RETURNING id INTO v_sid;

  -- 2026-03-01 PM SC (qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-03-01', 'PM', 0, 450.0, 459.37, 262, 0.15, 'completed')
  RETURNING id INTO v_sid;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Rachel' AND last_name = 'Andrews';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.75, 368.24, 11.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ramandeep' AND last_name = 'Kaur';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Gina' AND last_name = 'Costa';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.5);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.5, 15.75, 368.24, 11.69);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Cunha';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Wayne' AND last_name = 'Mezinis';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paolo' AND last_name = 'Anaya Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Paula' AND last_name = 'Antonelli';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Kristen' AND last_name = 'Burbridge';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Cody' AND last_name = 'Fouche';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Donovan' AND last_name = 'Moses-Batson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'James' AND last_name = 'Poulson';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Esther' AND last_name = 'Alvarez';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Iraina' AND last_name = 'Sheffie';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Ilda' AND last_name = 'Jeronimo-Silva';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Claudia' AND last_name = 'Romero';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Thao' AND last_name = 'Nguyen';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 1.0);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 1.0, 15.75, 368.24, 23.38);
  END IF;
  SELECT id INTO v_eid FROM employees WHERE first_name = 'Chon' AND last_name = 'Scott';
  IF v_eid IS NOT NULL THEN
    INSERT INTO session_shares (session_id, employee_id, shares) VALUES (v_sid, v_eid, 0.75);
    INSERT INTO commission_payouts (session_id, employee_id, shares, total_shares_in_session, commission_pool, payout_amount)
    VALUES (v_sid, v_eid, 0.75, 15.75, 368.24, 17.54);
  END IF;

  -- 2026-03-02 PM SC (non-qualifying)
  INSERT INTO sessions (location_id, session_date, shift, day_of_week, target_rpa, actual_rpa, attendance, comm_rate, status)
  VALUES (v_sc, '2026-03-02', 'PM', 1, 590.0, 542.33, 318, 0.15, 'completed')
  RETURNING id INTO v_sid;

END $$;

-- Auto-assign nicknames to all employees with 2+ qualifying sessions
DO $$
DECLARE
  v_emp RECORD;
  v_nick TEXT;
  v_count INT;
BEGIN
  FOR v_emp IN SELECT DISTINCT ss.employee_id
    FROM session_shares ss
    JOIN sessions s ON s.id = ss.session_id
    WHERE s.status = 'completed' AND s.actual_rpa IS NOT NULL AND s.actual_rpa > s.target_rpa
    GROUP BY ss.employee_id
    HAVING COUNT(DISTINCT ss.session_id) >= 2
  LOOP
    -- Skip if already has a nickname
    SELECT COUNT(*) INTO v_count FROM nicknames WHERE assigned_to = v_emp.employee_id;
    IF v_count = 0 THEN
      SELECT nickname INTO v_nick FROM nicknames WHERE assigned_to IS NULL ORDER BY random() LIMIT 1;
      IF v_nick IS NOT NULL THEN
        UPDATE nicknames SET assigned_to = v_emp.employee_id, assigned_at = NOW(), milestone_type = 'sessions_2'
        WHERE nickname = v_nick;
      END IF;
    END IF;
  END LOOP;
END $$;