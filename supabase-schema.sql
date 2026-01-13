-- Revenue OS Database Schema for Supabase
-- Run this in your Supabase SQL Editor

-- Users table (extends Supabase auth.users)
CREATE TABLE IF NOT EXISTS profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email TEXT UNIQUE NOT NULL,
  full_name TEXT,
  role TEXT DEFAULT 'owner',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- MRR Tracking
CREATE TABLE IF NOT EXISTS mrr_tracking (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  week_start DATE NOT NULL,
  current_mrr NUMERIC(10, 2) DEFAULT 0,
  new_deals NUMERIC(10, 2) DEFAULT 0,
  churned_mrr NUMERIC(10, 2) DEFAULT 0,
  target_mrr NUMERIC(10, 2) DEFAULT 50000,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Dream 100 List
CREATE TABLE IF NOT EXISTS dream100 (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  company_name TEXT NOT NULL,
  contact_name TEXT,
  position TEXT,
  industry TEXT,
  status TEXT DEFAULT 'identified',
  priority INTEGER DEFAULT 3,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Pipeline / Leads
CREATE TABLE IF NOT EXISTS pipeline (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  company_name TEXT NOT NULL,
  contact_name TEXT,
  email TEXT,
  phone TEXT,
  stage TEXT DEFAULT 'connected',
  potential_value NUMERIC(10, 2),
  probability INTEGER DEFAULT 50,
  last_contact DATE,
  next_action TEXT,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Active Clients
CREATE TABLE IF NOT EXISTS clients (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  company_name TEXT NOT NULL,
  contact_name TEXT,
  monthly_value NUMERIC(10, 2) NOT NULL,
  start_date DATE NOT NULL,
  status TEXT DEFAULT 'active',
  assigned_to TEXT,
  hours_allocated INTEGER DEFAULT 10,
  satisfaction_score INTEGER,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Economics / Book-a-Call Metrics
CREATE TABLE IF NOT EXISTS economics_metrics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  week_start DATE NOT NULL,
  ad_spend NUMERIC(10, 2) DEFAULT 0,
  clicks INTEGER DEFAULT 0,
  landing_page_views INTEGER DEFAULT 0,
  leads INTEGER DEFAULT 0,
  qualified_leads INTEGER DEFAULT 0,
  booked_calls INTEGER DEFAULT 0,
  showed_calls INTEGER DEFAULT 0,
  closed_deals INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Team Members
CREATE TABLE IF NOT EXISTS team_members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  role TEXT NOT NULL,
  hours_per_week INTEGER DEFAULT 40,
  hourly_rate NUMERIC(10, 2),
  status TEXT DEFAULT 'active',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Daily Priorities
CREATE TABLE IF NOT EXISTS daily_priorities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  priority_1 TEXT,
  priority_2 TEXT,
  priority_3 TEXT,
  win_yesterday TEXT,
  blocker TEXT,
  completed BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Prospecting Activities
CREATE TABLE IF NOT EXISTS prospecting_activities (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES profiles(id) ON DELETE CASCADE,
  date DATE NOT NULL,
  connections_made INTEGER DEFAULT 0,
  conversations INTEGER DEFAULT 0,
  calls_booked INTEGER DEFAULT 0,
  time_spent_minutes INTEGER DEFAULT 60,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE mrr_tracking ENABLE ROW LEVEL SECURITY;
ALTER TABLE dream100 ENABLE ROW LEVEL SECURITY;
ALTER TABLE pipeline ENABLE ROW LEVEL SECURITY;
ALTER TABLE clients ENABLE ROW LEVEL SECURITY;
ALTER TABLE economics_metrics ENABLE ROW LEVEL SECURITY;
ALTER TABLE team_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE daily_priorities ENABLE ROW LEVEL SECURITY;
ALTER TABLE prospecting_activities ENABLE ROW LEVEL SECURITY;

-- RLS Policies (users can only see their own data)
CREATE POLICY "Users can view own profile" ON profiles FOR SELECT USING (auth.uid() = id);
CREATE POLICY "Users can update own profile" ON profiles FOR UPDATE USING (auth.uid() = id);

CREATE POLICY "Users can view own mrr" ON mrr_tracking FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Users can insert own mrr" ON mrr_tracking FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can update own mrr" ON mrr_tracking FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "Users can manage own dream100" ON dream100 FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own pipeline" ON pipeline FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own clients" ON clients FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own economics" ON economics_metrics FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own team" ON team_members FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own priorities" ON daily_priorities FOR ALL USING (auth.uid() = user_id);
CREATE POLICY "Users can manage own activities" ON prospecting_activities FOR ALL USING (auth.uid() = user_id);

-- Create indexes for better performance
CREATE INDEX idx_mrr_user_week ON mrr_tracking(user_id, week_start DESC);
CREATE INDEX idx_pipeline_user_stage ON pipeline(user_id, stage);
CREATE INDEX idx_clients_user_status ON clients(user_id, status);
CREATE INDEX idx_economics_user_week ON economics_metrics(user_id, week_start DESC);
CREATE INDEX idx_priorities_user_date ON daily_priorities(user_id, date DESC);
