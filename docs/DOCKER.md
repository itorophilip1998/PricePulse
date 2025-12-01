# Docker Setup Guide

This guide explains the Docker setup for PricePulse AI.

## Architecture

The Docker setup includes:

1. **PostgreSQL** - Database server
2. **pgAdmin** - Database management UI
3. **Backend** - NestJS API server
4. **Frontend** - Next.js user interface
5. **Admin** - Next.js admin panel
6. **Nginx** - Reverse proxy (optional, for production)

## Services Overview

### PostgreSQL
- **Container**: `pricepulse-postgres`
- **Port**: 5432
- **Database**: pricepulse
- **User**: pricepulse
- **Password**: pricepulse123
- **Volume**: `postgres_data` (persistent)

### pgAdmin
- **Container**: `pricepulse-pgadmin`
- **Port**: 5050
- **Email**: admin@pricepulse.ai
- **Password**: admin123
- **Volume**: `pgadmin_data` (persistent)

### Backend
- **Container**: `pricepulse-backend`
- **Port**: 3000
- **Health Check**: http://localhost:3000/health
- **Auto-migrations**: Runs on startup

### Frontend
- **Container**: `pricepulse-frontend`
- **Port**: 3001
- **URL**: http://localhost:3001

### Admin
- **Container**: `pricepulse-admin`
- **Port**: 3002
- **URL**: http://localhost:3002

## Environment Variables

### Backend Environment

The backend service uses environment variables from `backend/.env` or docker-compose.yml:

```env
DATABASE_URL=postgresql://pricepulse:pricepulse123@postgres:5432/pricepulse?schema=public
JWT_ACCESS_SECRET=your-secret-key
JWT_REFRESH_SECRET=your-refresh-secret-key
PORT=3000
NODE_ENV=production
```

### Frontend/Admin Environment

Set in `docker-compose.yml` or `.env.local` files:

```env
NEXT_PUBLIC_API_URL=http://localhost:3000
```

## Volumes

- `postgres_data` - PostgreSQL database files
- `pgadmin_data` - pgAdmin configuration and data
- `backend_logs` - Backend application logs

## Networking

All services are on the `pricepulse-network` bridge network, allowing them to communicate using service names:

- Backend → Database: `postgres:5432`
- Frontend → Backend: `backend:3000`
- Admin → Backend: `backend:3000`

## Development vs Production

### Development Mode

Services run with:
- Hot reload enabled (via volume mounts)
- Development dependencies
- Debug logging

### Production Mode

To run in production mode:

```bash
# Enable nginx reverse proxy
docker-compose --profile production up -d

# Or set NODE_ENV=production in environment
```

## Troubleshooting

### Services won't start

1. Check Docker is running: `docker info`
2. Check ports are available: `lsof -i :3000,3001,3002,5432,5050`
3. View logs: `docker-compose logs [service-name]`

### Database connection issues

1. Ensure PostgreSQL is healthy: `docker exec pricepulse-postgres pg_isready -U pricepulse`
2. Check backend logs: `docker logs pricepulse-backend`
3. Verify DATABASE_URL in backend container

### Frontend/Admin not loading

1. Check if backend is running: `curl http://localhost:3000/health`
2. Verify NEXT_PUBLIC_API_URL is set correctly
3. Check browser console for errors

### Reset everything

```bash
# Stop and remove all containers and volumes
docker-compose down -v

# Remove images (optional)
docker-compose down --rmi all

# Start fresh
./start.sh
```

## Building Images

Images are built automatically on first run. To rebuild:

```bash
# Rebuild all images
docker-compose build

# Rebuild specific service
docker-compose build backend

# Rebuild without cache
docker-compose build --no-cache
```

## Performance Tips

1. **Resource Limits**: Add resource limits in docker-compose.yml for production
2. **Caching**: Use Docker layer caching for faster builds
3. **Multi-stage builds**: Already implemented in Dockerfiles
4. **Volume mounts**: Use named volumes for better performance

## Security Notes

⚠️ **Important**: The default passwords and secrets in docker-compose.yml are for development only!

For production:
1. Change all default passwords
2. Use Docker secrets or environment files
3. Enable SSL/TLS
4. Use strong JWT secrets
5. Restrict network access
6. Enable firewall rules

## Monitoring

### View all logs
```bash
docker-compose logs -f
```

### View specific service logs
```bash
docker-compose logs -f backend
docker-compose logs -f frontend
```

### Container stats
```bash
docker stats
```

### Health checks
```bash
# Backend
curl http://localhost:3000/health

# PostgreSQL
docker exec pricepulse-postgres pg_isready -U pricepulse
```

