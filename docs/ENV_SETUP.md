# Environment Variables Setup Guide

This guide explains how to configure environment variables for all PricePulse services.

## 📁 Environment Files Location

Each service has its own environment file:

- **Backend**: `backend/.env`
- **Frontend**: `frontend/.env.local`
- **Admin**: `admin/.env.local`
- **Mobile**: `mobile/.env`
- **Root**: `.env` (for docker-compose)

## 🔧 Backend Environment Variables (`backend/.env`)

### Database
```env
DATABASE_URL=postgresql://pricepulse:pricepulse123@postgres:5432/pricepulse?schema=public
# For local development (outside Docker):
# DATABASE_URL=postgresql://pricepulse:pricepulse123@localhost:5432/pricepulse?schema=public
```

### JWT Configuration
```env
JWT_ACCESS_SECRET=your-super-secret-access-token-key-change-in-production-min-32-chars
JWT_REFRESH_SECRET=your-super-secret-refresh-token-key-change-in-production-min-32-chars
JWT_ACCESS_EXPIRES_IN=15m
JWT_REFRESH_EXPIRES_IN=7d
```

### Google OAuth (Optional)
```env
GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret
GOOGLE_CALLBACK_URL=http://localhost:3000/auth/google/callback
```

### Email/SMTP (Optional)
```env
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_SECURE=false
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
SMTP_FROM=noreply@pricepulse.ai
```

### Server Configuration
```env
PORT=3000
NODE_ENV=development
CORS_ORIGINS=http://localhost:3001,http://localhost:3002,http://localhost:8081,http://localhost:19006
FRONTEND_URL=http://localhost:3001
```

### Admin Configuration
```env
ADMIN_EMAIL=admin@pricepulse.ai
ADMIN_PASSWORD=Admin@123!
```

### Token Expiration
```env
VERIFICATION_EXPIRY_HOURS=24
PASSWORD_RESET_EXPIRY_HOURS=1
```

## 🌐 Frontend Environment Variables (`frontend/.env.local`)

```env
NEXT_PUBLIC_API_URL=http://localhost:3000
NEXT_PUBLIC_GOOGLE_CLIENT_ID=your-google-web-client-id
NEXT_PUBLIC_ENVIRONMENT=development
NEXT_PUBLIC_DEBUG=false
```

## 👨‍💼 Admin Environment Variables (`admin/.env.local`)

```env
NEXT_PUBLIC_API_URL=http://localhost:3000
NEXT_PUBLIC_GOOGLE_CLIENT_ID=your-google-web-client-id
NEXT_PUBLIC_ENVIRONMENT=development
NEXT_PUBLIC_DEBUG=false
```

## 📱 Mobile Environment Variables (`mobile/.env`)

```env
# API Configuration
EXPO_PUBLIC_API_URL=http://localhost:3000
EXPO_PUBLIC_API_TIMEOUT=10000

# Google OAuth (Optional)
EXPO_PUBLIC_GOOGLE_CLIENT_ID=your-google-web-client-id
EXPO_PUBLIC_GOOGLE_WEB_CLIENT_ID=your-google-web-client-id
EXPO_PUBLIC_GOOGLE_IOS_CLIENT_ID=your-google-ios-client-id
EXPO_PUBLIC_GOOGLE_ANDROID_CLIENT_ID=your-google-android-client-id

# App Configuration
EXPO_PUBLIC_ENVIRONMENT=development
EXPO_PUBLIC_DEBUG=false
```

## 🐳 Docker Compose Environment (`.env`)

The root `.env` file is used by `docker-compose.yml`:

```env
JWT_ACCESS_SECRET=your-super-secret-access-token-key
JWT_REFRESH_SECRET=your-super-secret-refresh-token-key
GOOGLE_CLIENT_ID=your-google-client-id
GOOGLE_CLIENT_SECRET=your-google-client-secret
SMTP_USER=your-email@gmail.com
SMTP_PASS=your-app-password
ADMIN_EMAIL=admin@pricepulse.ai
ADMIN_PASSWORD=Admin@123!
```

## 🚀 Quick Setup

1. **Backend**: Copy `backend/.env.example` to `backend/.env` and update values
2. **Frontend**: Copy `frontend/.env.example` to `frontend/.env.local` and update values
3. **Admin**: Copy `admin/.env.example` to `admin/.env.local` and update values
4. **Mobile**: Copy `mobile/.env.example` to `mobile/.env` and update values
5. **Root**: Create `.env` in root directory for docker-compose

## 🔐 Security Notes

- **Never commit `.env` files** - They are in `.gitignore`
- **Change all default secrets** in production
- **Use strong JWT secrets** (minimum 32 characters)
- **Use environment-specific values** for different environments
- **Rotate secrets regularly** in production

## 📝 Notes

- Next.js uses `.env.local` for local development
- Expo requires `EXPO_PUBLIC_` prefix for all public variables
- Environment variables are loaded at build time for Next.js/Expo
- Backend loads environment variables at runtime
- After changing env vars, restart the services

## 🔗 Service URLs

- **Backend API**: http://localhost:3000
- **Frontend**: http://localhost:3001
- **Admin Panel**: http://localhost:3002
- **PostgreSQL**: localhost:5432
- **pgAdmin**: http://localhost:5050

## 📱 Mobile Device Testing

For testing on physical devices, update `EXPO_PUBLIC_API_URL` to your computer's IP:

```env
EXPO_PUBLIC_API_URL=http://192.168.1.100:3000
```

Replace `192.168.1.100` with your computer's local IP address.

