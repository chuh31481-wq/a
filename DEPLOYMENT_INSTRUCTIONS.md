# 🚀 Manus-X Deployment Instructions (Urdu/English)

## ✅ Prerequisites Check Karo

Yeh sab secrets Replit mein already add hain:
- ✅ SUPABASE_URL
- ✅ SUPABASE_ANON_KEY  
- ✅ SUPABASE_SERVICE_ROLE_KEY
- ✅ DATABASE_URL
- ✅ GITHUB_TOKEN
- ✅ FRONTEND_REPO_URL (https://github.com/chuh31481-wq/manusx-frontend)
- ✅ BACKEND_REPO_URL (https://github.com/chuh31481-wq/manusx-backend)
- ✅ VERCEL_TOKEN
- ✅ GEMINI_API_KEY (10 keys for rotation)

---

## 📦 Step 1: Frontend GitHub Push

Replit Shell mein yeh command run karo:

```bash
./deploy-frontend.sh
```

Yeh script:
- Frontend code ko Git mein initialize karegi
- GitHub repository mein push karegi
- Confirmation degi

---

## 📦 Step 2: Backend GitHub Push

```bash
./deploy-backend.sh
```

Yeh script:
- Backend code ko Git mein initialize karegi  
- GitHub repository mein push karegi
- Confirmation degi

---

## 🌐 Step 3: Vercel Deployment

### Option A: Vercel Dashboard Se (Recommended)

1. [Vercel Dashboard](https://vercel.com/dashboard) pe jao
2. "Add New" → "Project" click karo
3. "Import Git Repository" select karo
4. `manusx-frontend` repository select karo
5. **Environment Variables** add karo:
   - `VITE_SUPABASE_URL` = (apna Supabase URL)
   - `VITE_SUPABASE_ANON_KEY` = (apna Supabase Anon Key)
6. "Deploy" button click karo
7. 2-3 minute wait karo
8. ✅ Live URL mil jayega!

### Option B: CLI Se (Advanced)

```bash
./deploy-vercel.sh
```

**Note:** Pehli baar ke liye Dashboard use karo, easier hai!

---

## 🔧 Step 4: Supabase Configuration

### Supabase Dashboard mein:

1. [Supabase Dashboard](https://supabase.com/dashboard) → Apni project
2. **Authentication** → **URL Configuration**:
   - Site URL: `https://your-vercel-app.vercel.app`
   - Redirect URLs add karo:
     - `https://your-vercel-app.vercel.app`
     - `http://localhost:5173` (local testing ke liye)
3. **Authentication** → **Providers**:
   - Google enable karo (agar chahte ho)
   - GitHub enable karo (agar chahte ho)
   - Email enable karo

---

## 🧪 Step 5: Testing

### Local Testing (Replit mein):
1. Application Replit mein chal raha hai: Port 5000
2. Landing page pe "Get Started" click karo
3. Supabase Auth form dikhega
4. Sign up / Login test karo

### Production Testing (Vercel):
1. Vercel URL open karo
2. "Get Started" click karo
3. Supabase se sign up karo
4. Dashboard dikhai dena chahiye

### AI Agent Testing:
1. Dashboard mein "New Task" create karo
2. Prompt do: "Create a simple email automation"
3. AI agent plan generate karega
4. Execute karke dekho

---

## 📊 GitHub Actions Configuration

Backend mein already GitHub Actions workflow hai (`.github/workflows/backend-automation.yml`).

### Backend Repo mein Secrets Add Karo:

1. GitHub repo pe jao: https://github.com/chuh31481-wq/manusx-backend
2. **Settings** → **Secrets and variables** → **Actions**
3. Yeh secrets add karo:

```
DATABASE_URL = (same as Replit secret)
SESSION_SECRET = (same as Replit secret)
SUPABASE_URL = (same as Replit secret)
SUPABASE_SERVICE_ROLE_KEY = (same as Replit secret)
GEMINI_API_KEY = (same as Replit secret)
GEMINI_API_KEY_2 = (same as Replit secret)
... upto GEMINI_API_KEY_10
```

---

## 🎯 Final Checklist

- [ ] Frontend GitHub pe push ho gaya
- [ ] Backend GitHub pe push ho gaya
- [ ] Vercel pe frontend deploy ho gaya
- [ ] Supabase redirect URLs configure ho gaye
- [ ] Production pe login test kar liya
- [ ] AI agent test kar liya
- [ ] GitHub Actions secrets add kar diye

---

## 🐛 Common Issues

### Issue: "Supabase not configured" error
**Fix:** Environment variables check karo Vercel dashboard mein

### Issue: "Redirect URI mismatch"
**Fix:** Supabase dashboard mein redirect URLs add karo

### Issue: Login ke baad redirect nahi ho raha
**Fix:** Supabase Site URL check karo

---

## 📞 Support

Agar koi issue aaye to:
1. Browser console logs dekho (F12)
2. Vercel deployment logs dekho
3. Supabase logs dekho

Application fully ready hai! 🎉
