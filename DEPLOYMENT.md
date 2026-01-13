# Revenue OS - Deployment Guide

## 🚀 Quick Start (15 minutes to live dashboard)

### Step 1: Set Up Supabase (5 minutes)

1. **Create Supabase Account**
   - Go to https://supabase.com
   - Sign up with GitHub (fastest)
   - Click "New Project"
   - Name: `revenue-os`
   - Database Password: Create a strong password (save it!)
   - Region: Choose closest to Singapore (ap-southeast-1)
   - Wait 2 minutes for project to initialize

2. **Run Database Schema**
   - In Supabase dashboard, go to "SQL Editor"
   - Click "New Query"
   - Copy entire contents of `supabase-schema.sql`
   - Paste and click "Run"
   - You should see "Success. No rows returned"

3. **Get API Credentials**
   - Go to Project Settings → API
   - Copy these two values:
     - `Project URL` (looks like: https://xxxxx.supabase.co)
     - `anon public` key (long string starting with eyJh...)

### Step 2: Deploy to Vercel (5 minutes)

1. **Create GitHub Repository**
   ```bash
   # In your terminal, from the revenue-os-app folder:
   git init
   git add .
   git commit -m "Initial commit - Revenue OS"
   
   # Create new repo on GitHub (https://github.com/new)
   # Name it: revenue-os
   # Then push:
   git remote add origin https://github.com/YOUR_USERNAME/revenue-os.git
   git branch -M main
   git push -u origin main
   ```

2. **Deploy to Vercel**
   - Go to https://vercel.com
   - Sign in with GitHub
   - Click "Add New" → "Project"
   - Import your `revenue-os` repository
   - Click "Deploy"
   - Wait 2-3 minutes

3. **Add Environment Variables**
   - After deployment, go to Project Settings → Environment Variables
   - Add two variables:
     ```
     NEXT_PUBLIC_SUPABASE_URL = (paste your Supabase Project URL)
     NEXT_PUBLIC_SUPABASE_ANON_KEY = (paste your anon key)
     ```
   - Click "Redeploy" to apply changes

### Step 3: Access Your Dashboard (1 minute)

- Your live URL: `https://revenue-os-xxxx.vercel.app`
- Vercel will show you the URL after deployment
- Bookmark it!

---

## 📱 Optional: Custom Domain (5 minutes)

1. **Buy Domain** (if you don't have one)
   - Namecheap: ~$12/year for .com
   - Or use contentclinic.com subdomain

2. **Add to Vercel**
   - In Vercel project: Settings → Domains
   - Add: `revenueos.contentclinic.com` (or your choice)
   - Follow DNS instructions
   - Wait 10-30 minutes for DNS propagation

---

## 🔐 Set Up Authentication (Optional - Phase 2)

Currently the app works without login. To add user authentication:

1. **Enable Email Auth in Supabase**
   - Go to Authentication → Providers
   - Enable "Email"
   - Configure email templates (optional)

2. **Add Auth Components** (I'll build these in Phase 2)
   - Login page
   - Sign up page
   - Password reset
   - Protected routes

---

## 🛠️ Local Development

If you want to run this locally before deploying:

```bash
# Install dependencies
npm install

# Create .env.local file
cp .env.example .env.local
# Edit .env.local with your Supabase credentials

# Run development server
npm run dev

# Open http://localhost:3000
```

---

## 📊 Phase 1 Complete ✅

**What's Live:**
- ✅ Dashboard with MRR tracking
- ✅ 4 domain status cards (Prospecting, Leads, Clients, Economics)
- ✅ Today's priorities (3 tasks)
- ✅ Yesterday's win tracker
- ✅ Current blocker field
- ✅ This week snapshot
- ✅ $50K target progress bar
- ✅ Mobile responsive
- ✅ Auto-save (data persists in Supabase)
- ✅ Clean, professional UI

**What's Coming in Phase 2:**
- Pipeline Kanban board (drag & drop)
- Economics metrics (all NHB book-a-call model metrics)
- Team capacity dashboard
- Charts and graphs
- Export reports
- Email notifications

---

## 🎯 Customization Options

### Change Target from $50K to something else:

Edit `app/page.tsx`, line 22:
```typescript
const [targetMRR] = useState(50000); // Change to your target
```

### Add Your Team Members:

In Supabase SQL Editor, run:
```sql
INSERT INTO team_members (user_id, name, role, hours_per_week)
VALUES 
  ((SELECT id FROM profiles LIMIT 1), 'Gladys Wong', 'CRO', 20),
  ((SELECT id FROM profiles LIMIT 1), 'Aliz', 'Copywriter', 30),
  ((SELECT id FROM profiles LIMIT 1), 'Joenel', 'Media Buyer', 30);
```

### Change Color Scheme:

Edit `app/globals.css` to customize colors.

---

## 🐛 Troubleshooting

**Problem:** Dashboard shows but data doesn't save
- **Fix:** Check environment variables are set in Vercel
- **Fix:** Verify Supabase schema was run successfully

**Problem:** Can't access Supabase
- **Fix:** Check Row Level Security policies (RLS)
- **Fix:** Temporarily disable RLS for testing

**Problem:** Build fails on Vercel
- **Fix:** Check build logs for specific error
- **Fix:** Ensure all dependencies are in package.json

---

## 💰 Cost Breakdown

**Total Monthly Cost: $0-25**

- **Supabase:** FREE tier
  - 500MB database
  - 50,000 monthly active users
  - 2GB file storage
  - Upgrade: $25/month (unlimited everything)

- **Vercel:** FREE tier
  - Unlimited deployments
  - 100GB bandwidth/month
  - Custom domains
  - Upgrade: $20/month (more team members)

- **Domain:** $12/year (one-time)

**Recommendation:** Start free, upgrade when you hit limits (you won't for a while).

---

## 🔄 How to Update

When I push Phase 2 updates:

1. Pull latest code from GitHub
2. Vercel auto-deploys (no action needed)
3. Or manually: `git pull && git push`

---

## 📞 Support

If something breaks or you need help:
1. Check Vercel deployment logs
2. Check Supabase logs (Database → Logs)
3. Ask me and I'll debug it

---

## ✨ What Makes This Special

This isn't a generic dashboard template. This is built specifically for YOUR business model:

- **Dream 100 prospecting** (Chet Holmes method)
- **Book-a-call metrics** (NHB framework)
- **$50K MRR target** (your specific goal)
- **Your team structure** (Gladys, Aliz, Joenel)
- **Content Clinic branding** (not generic SaaS)

---

**Next Steps:**
1. ✅ Follow Step 1-3 above
2. ✅ Access your live dashboard
3. ✅ Test adding priorities for today
4. ✅ Confirm data saves/loads
5. ✅ Let me know when you're ready for Phase 2

**Time to go live: 15 minutes** ⏱️

Ready to deploy? Let's go! 🚀
