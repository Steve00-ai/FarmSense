# 🌐 FarmSense Prototype - Public Access Guide

Create a shareable link to test your FarmSense application!

## 🚀 Quick Start (5 Minutes)

### Prerequisites
- Both servers running (backend on port 8000, frontend on port 5173)
- ngrok installed (see below)

### Step-by-Step:

1. **Install ngrok:**
   ```bash
   brew install ngrok/ngrok/ngrok
   # Or download from https://ngrok.com/download
   ```

2. **Sign up for free ngrok account:**
   - Go to https://ngrok.com/signup
   - Get your authtoken from dashboard
   - Run: `ngrok config add-authtoken YOUR_TOKEN`

3. **Start ngrok tunnels:**

   **Terminal 1 - Backend:**
   ```bash
   ngrok http 8000
   ```
   Copy the HTTPS URL (e.g., `https://abc123.ngrok-free.app`)

   **Terminal 2 - Frontend:**
   ```bash
   ngrok http 5173
   ```
   Copy the HTTPS URL (e.g., `https://xyz789.ngrok-free.app`)

4. **Update Frontend Configuration:**

   Create `frontend/.env`:
   ```env
   VITE_API_URL=https://YOUR_BACKEND_NGROK_URL/api
   ```
   
   Example:
   ```env
   VITE_API_URL=https://abc123.ngrok-free.app/api
   ```

5. **Restart Frontend:**
   ```bash
   cd frontend
   npm run dev
   ```

6. **Share the Frontend URL:**
   ```
   https://xyz789.ngrok-free.app
   ```

## ✅ Done! 

Your prototype is now accessible to anyone with the link.

---

## 📝 Important Notes

- **URLs change** when you restart ngrok (free tier)
- **Keep both servers running** while sharing
- **Update `.env` file** if backend URL changes
- **Restart frontend** after changing `.env`

## 🔧 Alternative: localtunnel (No Signup)

```bash
npm install -g localtunnel

# Backend
lt --port 8000

# Frontend
lt --port 5173
```

Then update `frontend/.env` with the backend URL.

## 🎯 Testing Checklist

Before sharing:
- [ ] Both servers running
- [ ] ngrok tunnels active
- [ ] `.env` file configured
- [ ] Frontend restarted
- [ ] Test the frontend URL yourself
- [ ] Check browser console for errors
- [ ] Verify images load correctly

## 🐛 Troubleshooting

**CORS Errors?**
- Backend already configured to allow all origins for prototype
- Make sure backend is running

**API Not Working?**
- Check `.env` file has correct backend URL
- Verify ngrok tunnel is active
- Check browser console for errors

**Images Not Loading?**
- Images should work if backend is accessible
- Check network tab in browser dev tools

## 📱 Mobile Testing

The ngrok URLs work on mobile devices too! Share the frontend URL and test on phones/tablets.

## 🔒 Security Note

⚠️ These are **prototype links for testing only**!
- Don't use production data
- Free ngrok tier is not secure for production
- Consider authentication for real deployments

---

## 🎉 Share Your Prototype!

**Frontend URL:** `https://your-frontend-url.ngrok-free.app`

**What Testers Can Do:**
- View dashboard with real statistics
- Browse reports with images
- Add/edit crops and diseases
- Manage users
- Test search and filters

Happy Testing! 🚀

