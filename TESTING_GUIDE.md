# 🧪 Manus-X Testing Guide

## Local Testing (Replit mein currently running ✅)

### 1. Authentication Test
- URL: Your Replit preview URL (port 5000)
- Action: Click "Get Started" button
- Expected: Supabase Auth form dikhega
- Test: Email se sign up karo
- Result: Dashboard pe redirect hoga

### 2. Dashboard Test
- After login: Dashboard load hona chahiye
- Sidebar visible hona chahiye
- Theme toggle kaam karna chahiye

### 3. API Keys Management
- Sidebar → "API Keys" pe click karo
- Add new API key test karo
- Service name aur key enter karo
- Save karke check karo

## Production Testing (Vercel deployment ke baad)

### Frontend Testing
1. Vercel URL open karo
2. Landing page load hona chahiye
3. Sign up flow test karo
4. Dashboard access test karo

### AI Agent Testing

#### Test Prompt 1: Simple Task
```
Create a script to send daily email reports
```
**Expected:**
- CEO Agent execution plan banayega
- Steps breakdown dikhega
- Code generation hoga

#### Test Prompt 2: Complex Automation
```
Build an automation to:
1. Monitor new orders from Shopify
2. Send SMS notification via Twilio
3. Log to Google Sheets
```
**Expected:**
- Multi-step plan with dependencies
- Tool suggestions (Shopify, Twilio, Sheets APIs)
- Execution workflow

#### Test Prompt 3: Integration Task
```
Create GitHub automation to:
- Watch for new pull requests
- Run code quality checks
- Post results as comment
```
**Expected:**
- GitHub API integration suggestions
- Webhook setup instructions
- Code generation for automation

### API Endpoints Testing

#### 1. User Authentication
```bash
# Get current user (need to be logged in via browser first)
curl https://your-app.vercel.app/api/auth/user \
  -H "Authorization: Bearer YOUR_SUPABASE_TOKEN"
```

#### 2. Create Task
```bash
curl -X POST https://your-app.vercel.app/api/tasks \
  -H "Authorization: Bearer YOUR_SUPABASE_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "prompt": "Create email automation",
    "status": "pending"
  }'
```

#### 3. Analyze Task (CEO Agent)
```bash
curl -X POST https://your-app.vercel.app/api/tasks/{TASK_ID}/analyze \
  -H "Authorization: Bearer YOUR_SUPABASE_TOKEN"
```

#### 4. Execute Task
```bash
curl -X POST https://your-app.vercel.app/api/tasks/{TASK_ID}/execute \
  -H "Authorization: Bearer YOUR_SUPABASE_TOKEN"
```

## GitHub Actions Testing

### Manual Trigger Test
1. GitHub repo pe jao → Actions tab
2. "Backend Automation" workflow select karo
3. "Run workflow" click karo
4. Input do:
   - Prompt: "Test automation"
   - Task ID: (optional)
5. Run karke logs dekho

### Repository Dispatch Test
```bash
curl -X POST https://api.github.com/repos/chuh31481-wq/manusx-backend/dispatches \
  -H "Authorization: token YOUR_GITHUB_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{
    "event_type": "backend-automation",
    "client_payload": {
      "prompt": "Create test automation",
      "task_id": "test-123"
    }
  }'
```

## Performance Testing

### Load Testing
- Multiple users simultaneously login
- Concurrent task creation
- WebSocket connection stability

### AI Agent Load
- 5 tasks simultaneously create karo
- Execution time check karo
- Gemini API key rotation verify karo

## Error Scenarios Testing

### 1. Invalid Authentication
- Logout karke protected endpoint access karo
- Expected: 401 Unauthorized

### 2. Invalid Task Prompt
- Empty prompt bhejo
- Expected: Validation error

### 3. Database Connection
- Database disconnect karke test karo (staging only!)
- Expected: Graceful error message

### 4. API Key Rotation
- Sabhi Gemini keys exhaust karo
- Expected: Automatic rotation to next key

## Browser Compatibility
- ✅ Chrome
- ✅ Firefox
- ✅ Safari
- ✅ Edge

## Mobile Testing
- Responsive design check karo
- Touch interactions test karo
- Mobile login flow

## Security Testing

### 1. SQL Injection
Try: `'; DROP TABLE users; --` in inputs
Expected: Properly escaped/rejected

### 2. XSS
Try: `<script>alert('xss')</script>` in task prompts
Expected: Sanitized

### 3. CSRF
Test without proper headers
Expected: Request blocked

## Monitoring

### Logs Check Karo:
1. **Vercel Logs**: Deployment logs aur runtime logs
2. **Supabase Logs**: Auth events aur database queries  
3. **GitHub Actions**: Workflow execution logs
4. **Browser Console**: Frontend errors

## Success Criteria ✅

- [ ] Login/Signup working
- [ ] Dashboard loading properly
- [ ] API Keys CRUD operations
- [ ] Task creation working
- [ ] CEO Agent analyzing prompts
- [ ] Task execution generating code
- [ ] WebSocket real-time updates
- [ ] GitHub Actions triggering
- [ ] Gemini API rotation working
- [ ] No console errors
- [ ] Mobile responsive
- [ ] Fast load times (<3s)

---

## 🎉 All Tests Pass = Production Ready!
