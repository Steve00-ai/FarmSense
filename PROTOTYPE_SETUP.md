# FarmSense Prototype - Public Access Setup

This guide helps you create a public link to share your FarmSense prototype with testers.

## Quick Start (Using ngrok)

### Option 1: Automated Script

1. Make sure both servers are running:
   ```bash
   # Terminal 1 - Backend
   cd backend
   source venv/bin/activate
   python manage.py runserver
   
   # Terminal 2 - Frontend
   cd frontend
   npm run dev
   ```

2. Run the prototype launcher:
   ```bash
   chmod +x start_prototype.sh
   ./start_prototype.sh
   ```

3. Share the generated URLs with testers!

### Option 2: Manual ngrok Setup

1. **Install ngrok** (if not installed):
   ```bash
   brew install ngrok/ngrok/ngrok
   # Or download from https://ngrok.com/download
   ```

2. **Sign up for free ngrok account** (required):
   - Go to https://ngrok.com/signup
   - Get your authtoken
   - Run: `ngrok config add-authtoken YOUR_TOKEN`

3. **Start ngrok tunnels** (in separate terminals):

   Terminal 1 - Backend:
   ```bash
   ngrok http 8000
   ```
   Copy the HTTPS URL (e.g., `https://abc123.ngrok.io`)

   Terminal 2 - Frontend:
   ```bash
   ngrok http 5173
   ```
   Copy the HTTPS URL (e.g., `https://xyz789.ngrok.io`)

4. **Update Frontend API URL**:
   
   Edit `frontend/src/services/api.js`:
   ```javascript
   const API_BASE_URL = 'YOUR_BACKEND_NGROK_URL/api';
   // Example: const API_BASE_URL = 'https://abc123.ngrok.io/api';
   ```

5. **Update Django CORS settings**:
   
   Edit `backend/farmsense/settings.py`:
   ```python
   CORS_ALLOWED_ORIGINS = [
       'http://localhost:3000',
       'http://localhost:5173',
       'http://127.0.0.1:5173',
       'YOUR_FRONTEND_NGROK_URL',  # Add this
   ]
   ```

6. **Update ALLOWED_HOSTS**:
   ```python
   ALLOWED_HOSTS = ['localhost', '127.0.0.1', 'YOUR_BACKEND_NGROK_DOMAIN']
   ```

7. **Restart both servers** after making changes.

## Alternative Options

### Option 3: Using localtunnel (No signup required)

1. Install localtunnel:
   ```bash
   npm install -g localtunnel
   ```

2. Start tunnels:
   ```bash
   # Backend
   lt --port 8000 --subdomain farmsense-backend
   
   # Frontend
   lt --port 5173 --subdomain farmsense-frontend
   ```

### Option 4: Deploy to Cloud (Permanent Solution)

#### Backend (Django):
- **Railway**: https://railway.app
- **Render**: https://render.com
- **Heroku**: https://heroku.com
- **DigitalOcean App Platform**: https://www.digitalocean.com/products/app-platform

#### Frontend (React):
- **Vercel**: https://vercel.com (Recommended - Free, easy)
- **Netlify**: https://netlify.com
- **GitHub Pages**: https://pages.github.com

### Quick Vercel Deployment (Frontend)

1. Install Vercel CLI:
   ```bash
   npm install -g vercel
   ```

2. Deploy:
   ```bash
   cd frontend
   vercel
   ```

3. Update API URL in production build.

## Testing Checklist

Before sharing:

- [ ] Both servers are running
- [ ] ngrok tunnels are active
- [ ] Frontend can connect to backend
- [ ] Images are loading correctly
- [ ] All buttons are functional
- [ ] Test on mobile device
- [ ] Test with different browsers

## Sharing with Testers

Share this information:

1. **Frontend URL**: `https://your-frontend-url.ngrok.io`
2. **Test Credentials** (if needed):
   - Username: `admin`
   - Password: `admin123`

3. **What to Test**:
   - Dashboard statistics
   - Viewing reports with images
   - Adding/editing crops and diseases
   - User management
   - Search and filter functionality

## Troubleshooting

### CORS Errors
- Make sure backend CORS settings include the frontend ngrok URL
- Restart Django server after changing CORS settings

### Images Not Loading
- Check that media files are accessible
- Verify image URLs in API responses
- Ensure Django is serving media files in DEBUG mode

### Connection Refused
- Verify both servers are running
- Check ngrok tunnels are active
- Verify ports (8000 for backend, 5173 for frontend)

### ngrok Free Tier Limitations
- Free tier has session time limits
- URLs change on restart (unless using paid plan)
- Consider upgrading for production use

## Security Notes

⚠️ **Important**: These are prototype links for testing only!

- Don't use production data
- ngrok free tier is not secure for production
- Consider authentication for real deployments
- Use environment variables for sensitive data

## Next Steps

For production deployment:
1. Set up proper domain
2. Configure SSL certificates
3. Set up database (PostgreSQL recommended)
4. Configure environment variables
5. Set up CI/CD pipeline
6. Add monitoring and logging

