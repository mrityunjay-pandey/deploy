#!/bin/bash

# Railway Backend Deployment Script
echo "🚂 Preparing backend for Railway deployment..."

# Check if we're in the backend directory
if [ ! -f "package.json" ]; then
    echo "❌ Please run this script from the backend directory"
    exit 1
fi

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "⚠️  .env file not found. Creating template..."
    cat > .env << EOF
# Database
MONGODB_URI=mongodb://localhost:27017/civicsync

# JWT
JWT_SECRET=your-super-secret-jwt-key-change-this-in-production
JWT_REFRESH_SECRET=your-super-secret-refresh-key-change-this-in-production

# Server
PORT=5000
NODE_ENV=production

# Frontend URL (will be updated after Vercel deployment)
FRONTEND_URL=http://localhost:3000

# Razorpay (optional - add your keys)
RAZORPAY_KEY_ID=your-razorpay-key-id
RAZORPAY_KEY_SECRET=your-razorpay-key-secret

# Email (optional - for notifications)
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your-email@gmail.com
EMAIL_PASS=your-app-password
EOF
    echo "✅ Created .env template. Please update with your actual values."
fi

echo "✅ Backend is ready for Railway deployment!"
echo ""
echo "Next steps:"
echo "1. Go to https://railway.app"
echo "2. Create new project from GitHub repo"
echo "3. Select the backend folder"
echo "4. Add environment variables in Railway dashboard"
echo "5. Deploy!"
