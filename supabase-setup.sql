-- ================================================================
-- JobPulse — Supabase Database Setup
-- Run this entire file in: Supabase Dashboard → SQL Editor → Run
-- ================================================================

-- 1. APPLICATIONS TABLE
create table if not exists applications (
  id            bigserial primary key,
  company       text not null,
  role          text not null,
  type          text default 'Direct',          -- Direct | Referral
  platform      text,
  date_applied  date,
  status        text default 'Applied',         -- Applied | Interviewing | Offer | Rejected | Ghosted | Withdrawn
  priority      text default 'Medium',          -- High | Medium | Low
  replied       text default 'No',              -- Yes | No
  followup_date date,
  followup_count int default 0,
  last_followup date,
  response_date date,
  interview_date date,
  salary        text,
  contact       text,
  url           text,
  rounds        text,
  notes         text,
  created_at    timestamptz default now()
);

-- 2. REFERRALS TABLE
create table if not exists referrals (
  id             bigserial primary key,
  name           text not null,
  company        text not null,
  role           text,
  position       text,
  date_referred  date,
  status         text default 'Pending',        -- Pending | Referred | Interviewing | Offer | Rejected
  linkedin       text default 'No',             -- Yes | No
  replied        text default 'No',             -- Yes | No
  thanks         text default 'No',             -- Yes | No (thank-you sent)
  followup_date  date,
  outcome        text default 'Awaiting',       -- Awaiting | Shortlisted | Rejected | Offer Received
  relation       text,                          -- College Friend | Ex-Colleague | LinkedIn Connection | Mentor | Family | Other
  notes          text,
  created_at     timestamptz default now()
);

-- 3. ENABLE ROW LEVEL SECURITY (makes it so only your app can read/write)
alter table applications enable row level security;
alter table referrals    enable row level security;

-- 4. OPEN POLICY (since this is your personal app with no login system)
--    This allows your anon key to read/write everything.
--    If you ever want to add login, replace these with user-based policies.
create policy "allow_all_applications" on applications for all using (true) with check (true);
create policy "allow_all_referrals"    on referrals    for all using (true) with check (true);

-- ================================================================
-- DONE! Your tables are ready.
-- Go back to JobPulse and paste your Project URL + anon key.
-- ================================================================
