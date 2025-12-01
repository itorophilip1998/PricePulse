#!/bin/bash

# PricePulse AI - Stop All Services Script

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

print_status() {
    echo -e "${GREEN}[INFO]${NC} $1"
}

print_header() {
    echo -e "${BLUE}========================================${NC}"
    echo -e "${BLUE}$1${NC}"
    echo -e "${BLUE}========================================${NC}"
}

# Use docker compose if available, otherwise docker-compose
if docker compose version &> /dev/null; then
    COMPOSE_CMD="docker compose"
else
    COMPOSE_CMD="docker-compose"
fi

print_header "Stopping PricePulse AI Services"

print_status "Stopping all containers..."
$COMPOSE_CMD down

print_status "All services stopped successfully! ✓"

echo ""
echo -e "${YELLOW}Note:${NC} Data volumes are preserved. To remove volumes, run:"
echo -e "  ${BLUE}$COMPOSE_CMD down -v${NC}"

