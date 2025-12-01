#!/bin/bash

# PricePulse AI - One-Click Startup Script
# This script starts all services in Docker containers

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_header() {
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}"
}

# Check if Docker is installed
check_docker() {
    print_status "Checking Docker installation..."
    if ! command -v docker &> /dev/null; then
        print_error "Docker is not installed. Please install Docker first."
        exit 1
    fi

    if ! command -v docker-compose &> /dev/null && ! docker compose version &> /dev/null; then
        print_error "Docker Compose is not installed. Please install Docker Compose first."
        exit 1
    fi

    # Check if Docker daemon is running
    if ! docker info &> /dev/null; then
        print_error "Docker daemon is not running. Please start Docker first."
        exit 1
    fi

    print_status "Docker is installed and running ✓"
}

# Check if .env files exist
check_env_files() {
    print_status "Checking environment files..."
    
    if [ ! -f "backend/.env" ]; then
        print_warning "backend/.env not found. Creating from example..."
        if [ -f "backend/.env.example" ]; then
            cp backend/.env.example backend/.env
            print_status "Created backend/.env from example"
        else
            print_warning "backend/.env.example not found. You may need to create backend/.env manually."
        fi
    fi

    if [ ! -f "frontend/.env.local" ]; then
        print_warning "frontend/.env.local not found. Creating from example..."
        if [ -f "frontend/.env.example" ]; then
            cp frontend/.env.example frontend/.env.local
            print_status "Created frontend/.env.local from example"
        fi
    fi

    if [ ! -f "admin/.env.local" ]; then
        print_warning "admin/.env.local not found. Creating from example..."
        if [ -f "admin/.env.example" ]; then
            cp admin/.env.example admin/.env.local
            print_status "Created admin/.env.local from example"
        fi
    fi
}

# Stop existing containers
stop_containers() {
    print_status "Stopping existing containers..."
    docker-compose down 2>/dev/null || docker compose down 2>/dev/null || true
}

# Start all services
start_services() {
    print_header "Starting PricePulse AI Services"
    
    print_status "Building and starting containers..."
    
    # Use docker compose if available, otherwise docker-compose
    if docker compose version &> /dev/null; then
        COMPOSE_CMD="docker compose"
    else
        COMPOSE_CMD="docker-compose"
    fi
    
    $COMPOSE_CMD up -d --build
    
    print_status "Waiting for services to be ready..."
    sleep 10
}

# Wait for services to be healthy
wait_for_services() {
    print_status "Waiting for services to be healthy..."
    
    # Wait for PostgreSQL
    print_status "Waiting for PostgreSQL..."
    timeout=60
    counter=0
    while ! docker exec pricepulse-postgres pg_isready -U pricepulse &> /dev/null; do
        sleep 2
        counter=$((counter + 2))
        if [ $counter -ge $timeout ]; then
            print_error "PostgreSQL failed to start within $timeout seconds"
            exit 1
        fi
    done
    print_status "PostgreSQL is ready ✓"
    
    # Wait for Backend
    print_status "Waiting for Backend API..."
    timeout=120
    counter=0
    while ! curl -f http://localhost:3000/health &> /dev/null 2>&1; do
        sleep 3
        counter=$((counter + 3))
        if [ $counter -ge $timeout ]; then
            print_warning "Backend API may not be ready yet. Check logs with: docker logs pricepulse-backend"
            break
        fi
    done
    
    # Wait for Frontend
    print_status "Waiting for Frontend..."
    sleep 5
    
    # Wait for Admin
    print_status "Waiting for Admin Panel..."
    sleep 5
}

# Run database migrations
run_migrations() {
    print_status "Running database migrations..."
    docker exec pricepulse-backend npm run prisma:migrate:deploy || print_warning "Migrations may have already been applied"
}

# Seed database
seed_database() {
    print_status "Seeding database..."
    docker exec pricepulse-backend npm run prisma:seed || print_warning "Database may already be seeded"
}

# Display service URLs
show_services() {
    print_header "Services are running!"
    echo ""
    echo -e "${GREEN}Backend API:${NC}     http://localhost:3000"
    echo -e "${GREEN}Frontend:${NC}         http://localhost:3001"
    echo -e "${GREEN}Admin Panel:${NC}      http://localhost:3002"
    echo -e "${GREEN}pgAdmin:${NC}          http://localhost:5050"
    echo ""
    echo -e "${YELLOW}pgAdmin Credentials:${NC}"
    echo -e "  Email:    admin@pricepulse.ai"
    echo -e "  Password: admin123"
    echo ""
    echo -e "${YELLOW}Database Connection (pgAdmin):${NC}"
    echo -e "  Host:     postgres"
    echo -e "  Port:     5432"
    echo -e "  Database: pricepulse"
    echo -e "  Username: pricepulse"
    echo -e "  Password: pricepulse123"
    echo ""
    echo -e "${YELLOW}Default Admin Account:${NC}"
    echo -e "  Email:    admin@pricepulse.ai"
    echo -e "  Password: Admin@123!"
    echo ""
    echo -e "${BLUE}Useful Commands:${NC}"
    echo -e "  View logs:        docker-compose logs -f [service-name]"
    echo -e "  Stop services:    docker-compose down"
    echo -e "  Restart service:  docker-compose restart [service-name]"
    echo -e "  View status:      docker-compose ps"
    echo ""
}

# Main execution
main() {
    print_header "PricePulse AI - One-Click Startup"
    
    check_docker
    check_env_files
    stop_containers
    start_services
    wait_for_services
    run_migrations
    seed_database
    show_services
    
    print_status "All services started successfully! 🚀"
}

# Run main function
main

