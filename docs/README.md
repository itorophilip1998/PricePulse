# PricePulse AI - Authentication System

Complete authentication system for PricePulse AI shopping aggregator with NestJS backend, Next.js frontend/admin, and Expo mobile support.

## Features

- ✅ User registration with email verification
- ✅ JWT-based authentication with refresh tokens
- ✅ Google OAuth integration
- ✅ Password reset flow
- ✅ Role-based access control (USER/ADMIN)
- ✅ Admin panel authentication
- ✅ Mobile app authentication with biometric support
- ✅ Secure token storage
- ✅ Audit logging
- ✅ Session management

## Tech Stack

- **Backend**: NestJS, Prisma, PostgreSQL, JWT, Passport
- **Frontend**: Next.js 14, React Hook Form, Zod
- **Admin**: Next.js 14, Tailwind CSS
- **Mobile**: Expo, React Native, Expo SecureStore, Biometric Auth

## Project Structure

```
PricePulse/
├── backend/          # NestJS backend
│   ├── prisma/       # Database schema and migrations
│   └── src/
│       ├── auth/     # Authentication module
│       ├── prisma/   # Prisma service
│       └── config/   # Configuration files
├── frontend/         # Next.js frontend
│   ├── app/auth/     # Auth pages
│   └── components/   # Auth components
├── admin/            # Next.js admin panel
│   └── app/admin/    # Admin auth pages
└── mobile/           # Expo mobile app
    ├── app/auth/     # Mobile auth screens
    └── lib/auth/     # Auth utilities
```

## Quick Start with Docker (Recommended)

### One-Click Startup

The easiest way to run PricePulse AI is using Docker. All services are containerized and can be started with a single command:

```bash
# Make the script executable (if not already)
chmod +x start.sh

# Start all services
./start.sh
```

This will:
- ✅ Start PostgreSQL database
- ✅ Start pgAdmin (database management UI)
- ✅ Start Backend API (NestJS)
- ✅ Start Frontend (Next.js)
- ✅ Start Admin Panel (Next.js)
- ✅ Run database migrations
- ✅ Seed the database with admin user

### Access Services

After running `./start.sh`, access the services at:

- **Backend API**: http://localhost:3000
- **Frontend**: http://localhost:3001
- **Admin Panel**: http://localhost:3002
- **pgAdmin**: http://localhost:5050

### pgAdmin Credentials

- **Email**: admin@pricepulse.ai
- **Password**: admin123

### Database Connection (for pgAdmin)

- **Host**: postgres
- **Port**: 5432
- **Database**: pricepulse
- **Username**: pricepulse
- **Password**: pricepulse123

### Stop All Services

```bash
./stop.sh
```

### Docker Commands

```bash
# View logs
docker-compose logs -f [service-name]

# Restart a service
docker-compose restart [service-name]

# View running containers
docker-compose ps

# Stop all services
docker-compose down

# Stop and remove volumes (⚠️ deletes data)
docker-compose down -v
```

## Manual Setup Instructions

### Prerequisites

- Node.js 18+
- PostgreSQL 16+
- Docker (optional, for database)

### 1. Database Setup

```bash
# Option 1: Using Docker (recommended)
docker-compose up -d postgres pgadmin

# Option 2: Use your own PostgreSQL instance
# Make sure PostgreSQL is running and create a database named 'pricepulse'
```

### 2. Backend Setup

```bash
cd backend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env
# Edit .env with your configuration

# Generate Prisma client
npm run prisma:generate

# Run migrations
npm run prisma:migrate

# Seed database (creates admin user)
npm run prisma:seed

# Start development server
npm run start:dev
```

**Mobile app (Clerk):** For sign-in and add-to-cart to work from the Expo app, set `CLERK_SECRET_KEY` in `backend/.env`. Get it from [Clerk Dashboard](https://dashboard.clerk.com) → your application → API Keys → Secret key. Without it, the app will show "Sign-in service is not set up yet" when adding to cart.

### 3. Frontend Setup

```bash
cd frontend

# Install dependencies
npm install

# Copy environment file
cp .env.example .env.local
# Edit .env.local with your API URL

# Start development server
npm run dev
```

### 4. Admin Panel Setup

```bash
cd admin

# Install dependencies
npm install

# Copy environment file
cp .env.example .env.local
# Edit .env.local with your API URL

# Start development server
npm run dev
```

### 5. Mobile App Setup

```bash
cd mobile

# Install dependencies
yarn install   # or npm install

# Copy environment file
cp .env.example .env
# Edit .env with your API URL

# Start Expo dev server
yarn start
```

#### Android (device or emulator)

**If `yarn android` fails with "ADB server didn't ACK" or "Operation not permitted":**

- Run commands in **Terminal.app** (or another system terminal), not inside Cursor’s integrated terminal, so ADB can start.
- Restart ADB: `adb kill-server && adb start-server` (run in Terminal).
- On macOS, if it still fails: **System Settings → Privacy & Security → Full Disk Access** and add Terminal (and/or Cursor if you use its terminal).

**Build and run on a connected device or emulator:**

```bash
cd mobile
yarn android
```

**Build a debug APK only** (install manually or via `adb install` later):

```bash
cd mobile
yarn android:apk
# APK output: mobile/android/app/build/outputs/apk/debug/app-debug.apk
```

**Development build (APK) via EAS** (no local Android SDK required):

```bash
cd mobile
yarn build:dev:android
# Download the APK from the EAS build page and install on device
```

#### iOS (simulator or device)

**Run on iOS Simulator (default):**

```bash
cd mobile
yarn ios
```

**Choose a specific device or simulator:**

```bash
cd mobile
yarn ios:simulator
```

**Development build for iOS (simulator) via EAS:**

```bash
cd mobile
yarn build:dev:ios
```

## Environment Variables

### Backend (.env)

```env
DATABASE_URL="postgresql://user:password@localhost:5432/pricepulse"
JWT_ACCESS_SECRET="your-secret-key"
JWT_REFRESH_SECRET="your-refresh-secret-key"
GOOGLE_CLIENT_ID="your-google-client-id"
GOOGLE_CLIENT_SECRET="your-google-client-secret"
SMTP_HOST="smtp.gmail.com"
SMTP_USER="your-email@gmail.com"
SMTP_PASS="your-app-password"
```

### Frontend/Admin (.env.local)

```env
NEXT_PUBLIC_API_URL="http://localhost:3000"
```

### Mobile (.env)

```env
EXPO_PUBLIC_API_URL="http://localhost:3000"
```

## API Endpoints

### Authentication

- `POST /auth/signup` - User registration
- `POST /auth/signin` - User/Admin login
- `POST /auth/verify-email` - Email verification
- `POST /auth/forgot-password` - Request password reset
- `POST /auth/reset-password` - Reset password
- `GET /auth/google` - Google OAuth initiation
- `GET /auth/google/callback` - Google OAuth callback
- `POST /auth/refresh-token` - Refresh access token
- `POST /auth/logout` - Logout
- `GET /auth/me` - Get current user

### Admin

- `POST /auth/admin/signin` - Admin login
- `POST /auth/admin/forgot-password` - Admin password reset

## Default Admin Credentials

After seeding:
- Email: `admin@pricepulse.ai`
- Password: `Admin@123!`

**Change these in production!**

## Security Features

- Password hashing with bcrypt
- JWT tokens with expiration
- Refresh token rotation
- Session management
- Audit logging
- CORS protection
- Input validation
- Rate limiting (to be configured)

## Testing

```bash
# Backend tests
cd backend
npm test

# E2E tests
npm run test:e2e
```

## Development

### Database Migrations

```bash
# Create migration
npm run prisma:migrate

# Reset database (development only)
npx prisma migrate reset
```

### Prisma Studio

```bash
npm run prisma:studio
```

## License

Private - PricePulse AI

