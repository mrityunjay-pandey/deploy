# 🚀 CivicSync Deployment Checklist

## ✅ Pre-deployment
- [ ] Code pushed to GitHub repository
- [ ] All environment variables documented
- [ ] Database schema ready
- [ ] API endpoints tested locally

## ✅ Frontend (Vercel)
- [ ] Vercel account created
- [ ] Project imported from GitHub
- [ ] Environment variables configured:
  - [ ] `BACKEND_URL`
  - [ ] `NEXT_PUBLIC_API_URL`
  - [ ] `NEXT_PUBLIC_SOCKET_URL`
- [ ] Deployment successful
- [ ] Frontend URL accessible

## ✅ Backend (Railway)
- [ ] Railway account created
- [ ] Project deployed from GitHub (backend folder)
- [ ] Environment variables configured:
  - [ ] `MONGODB_URI`
  - [ ] `JWT_SECRET`
  - [ ] `JWT_REFRESH_SECRET`
  - [ ] `FRONTEND_URL`
  - [ ] `NODE_ENV=production`
  - [ ] `PORT=8080`
- [ ] Deployment successful
- [ ] Health check endpoint working: `/api/health`

## ✅ Database (MongoDB Atlas)
- [ ] MongoDB Atlas account created
- [ ] Cluster created (free tier)
- [ ] Database user created
- [ ] IP addresses whitelisted (0.0.0.0/0)
- [ ] Connection string obtained
- [ ] Database accessible from Railway

## ✅ Testing
- [ ] Backend health check: `https://your-railway-app.railway.app/api/health`
- [ ] Frontend loads: `https://your-vercel-app.vercel.app`
- [ ] User registration works
- [ ] User login works
- [ ] Issue reporting works
- [ ] Socket.io connection works (real-time features)

## ✅ Post-deployment
- [ ] Update Vercel environment variables with Railway URL
- [ ] Redeploy Vercel (if needed)
- [ ] Test all major features
- [ ] Monitor logs for errors
- [ ] Set up monitoring/alerts (optional)

## 🔗 Your URLs
- **Frontend**: `https://your-vercel-app.vercel.app`
- **Backend**: `https://your-railway-app.railway.app`
- **Health Check**: `https://your-railway-app.railway.app/api/health`

## 🆘 Troubleshooting
- Check Railway logs for backend errors
- Check Vercel function logs for API errors
- Verify environment variables are set correctly
- Test database connection from Railway
- Check CORS settings if frontend can't connect to backend

## 📝 Notes
- Railway free tier has usage limits
- Vercel free tier has bandwidth limits
- MongoDB Atlas free tier has storage limits
- Consider upgrading plans as your app grows
