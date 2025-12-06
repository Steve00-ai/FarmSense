# 🚀 Quick Prototype Link Setup

## Fastest Method: Using ngrok (Recommended)

### Step 1: Install ngrok

```bash
# macOS
brew install ngrok/ngrok/ngrok

# Or download from: https://ngrok.com/download
```

### Step 2: Sign up & Authenticate

1. Go to https://ngrok.com/signup (free account)
2. Get your authtoken from dashboard
3. Run: `ngrok config add-authtoken YOUR_TOKEN`

### Step 3: Start Your Servers

**Terminal 1 - Backend:**
```bash
cd backend
source venv/bin/activate
python manage.py runserver
```

**Terminal 2 - Frontend:**
```bash
cd frontend
npm run dev
```

### Step 4: Create Public Links

**Terminal 3 - Backend Tunnel:**
```bash
ngrok http 8000
```
Copy the HTTPS URL (e.g., `https://abc123.ngrok-free.app`)

**Terminal 4 - Frontend Tunnel:**
```bash
ngrok http 5173
```
Copy the HTTPS URL (e.g., `https://xyz789.ngrok-free.app`)

### Step 5: Update Configuration

1. **Update Frontend API URL:**
   
   Create/Edit `frontend/.env`:
   ```env
   REACT_APP_API_URL=https://YOUR_BACKEND_NGROK_URL/api
   ```
   
   Example:
   ```env
   REACT_APP_API_URL=https://abc123.ngrok-free.app/api
   ```

2. **Update Django CORS:**
   
   Edit `backend/farmsense/settings.py`:
   ```python
   CORS_ALLOWED_ORIGINS = [
       'http://localhost:3000',
       'http://localhost:5173',
       'http://127.0.0.1:5173',
       'https://YOUR_FRONTEND_NGROK_URL',  # Add this
   ]
   
   ALLOWED_HOSTS = ['localhost', '127.0.0.1', 'YOUR_BACKEND_NGROK_DOMAIN']
   ```

3. **Restart both servers**

### Step 6: Share the Link! 🎉

Share the **Frontend ngrok URL** with testers:
```
https://xyz789.ngrok-free.app
```

---

## Alternative: Using localtunnel (No Signup)

### Install:
```bash
npm install -g localtunnel
```

### Start Tunnels:
```bash
# Backend
lt --port 8000

# Frontend  
lt --port 5173
```

Copy the URLs and update configuration as above.

---

## One-Command Setup (After ngrok is installed)

```bash
./start_prototype.sh
```

This script will:
- Check if servers are running
- Start ngrok tunnels
- Display public URLs
- Update configuration automatically

---

## Testing Checklist

Before sharing:
- ✅ Both servers running
- ✅ ngrok tunnels active
- ✅ Frontend loads correctly
- ✅ API calls work (check browser console)
- ✅ Images display properly
- ✅ Test on mobile device

---

## Troubleshooting

**CORS Errors?**
- Make sure backend CORS includes frontend ngrok URL
- Restart Django after changing settings

**API Not Connecting?**
- Check `.env` file has correct backend URL
- Verify ngrok tunnel is active
- Check browser console for errors

**Images Not Loading?**
- Ensure Django media files are accessible
- Check image URLs in network tab

---

## Share This Info with Testers

**Frontend URL:** `https://your-frontend-url.ngrok-free.app`

**What to Test:**
- Dashboard with statistics
- Reports with images
- Adding/editing crops and diseases
- User management
- Search functionality

**Note:** These are prototype links for testing. URLs may change when you restart ngrok.

