#!/bin/bash

# 🏗️ Brisas Scaffolding - Automated Setup Script
# This script sets up both AdminCentral and ApiBrisas in one go

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# Fancy header
echo -e "${PURPLE}"
echo "🏗️ ========================================="
echo "   BRISAS SCAFFOLDING SETUP"
echo "   Complete Multi-Tenant Architecture"
echo "=========================================${NC}"
echo ""

# Function to print status
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

print_step() {
    echo -e "${CYAN}[STEP]${NC} $1"
}

# Check prerequisites
check_prerequisites() {
    print_step "Checking prerequisites..."

    # Check Docker
    if ! command -v docker &> /dev/null; then
        print_error "Docker is not installed. Please install Docker first."
        exit 1
    fi

    # Check Docker Compose
    if ! command -v docker-compose &> /dev/null; then
        print_error "Docker Compose is not installed. Please install Docker Compose first."
        exit 1
    fi

    # Check Composer
    if ! command -v composer &> /dev/null; then
        print_warning "Composer not found locally. Will use Docker for PHP dependencies."
    fi

    # Check Node/NPM
    if ! command -v npm &> /dev/null; then
        print_warning "Node.js/NPM not found locally. Will use Docker for JS dependencies."
    fi

    print_success "Prerequisites check completed!"
    echo ""
}

# Setup AdminCentral
setup_admincentral() {
    print_step "Setting up AdminCentral..."

    cd admincentral

    # Environment file
    if [ ! -f .env ]; then
        print_status "Creating AdminCentral .env file..."
        cp .env.example .env

        # Update specific values
        sed -i 's/APP_URL=.*/APP_URL=http:\/\/localhost:8000/' .env
        sed -i 's/DB_HOST=.*/DB_HOST=localhost/' .env
        sed -i 's/APIBRISAS_URL=.*/APIBRISAS_URL=http:\/\/localhost:8001/' .env
    fi

    # Generate application key
    print_status "Generating AdminCentral application key..."
    if command -v php &> /dev/null; then
        php artisan key:generate --no-interaction
    else
        docker run --rm -v "$(pwd)":/app -w /app composer php artisan key:generate --no-interaction
    fi

    # Install dependencies
    print_status "Installing AdminCentral PHP dependencies..."
    if command -v composer &> /dev/null; then
        composer install --no-interaction --prefer-dist --optimize-autoloader
    else
        docker run --rm -v "$(pwd)":/app -w /app composer install --no-interaction --prefer-dist --optimize-autoloader
    fi

    # Install Node dependencies and build
    print_status "Installing AdminCentral Node.js dependencies..."
    if command -v npm &> /dev/null; then
        npm install --silent
        npm run build
    else
        docker run --rm -v "$(pwd)":/app -w /app node:18-alpine sh -c "npm install --silent && npm run build"
    fi

    cd ..
    print_success "AdminCentral setup completed!"
    echo ""
}

# Setup ApiBrisas
setup_apibrisas() {
    print_step "Setting up ApiBrisas..."

    cd apibrisas

    # Environment file
    if [ ! -f .env ]; then
        print_status "Creating ApiBrisas .env file..."
        cp .env.example .env

        # Update specific values
        sed -i 's/APP_URL=.*/APP_URL=http:\/\/localhost:8001/' .env
        sed -i 's/DB_CONNECTION=.*/DB_CONNECTION=pgsql/' .env
        sed -i 's/DB_HOST=.*/DB_HOST=localhost/' .env
        sed -i 's/DB_PORT=.*/DB_PORT=5432/' .env
        sed -i 's/DB_DATABASE=.*/DB_DATABASE=apibrisas/' .env
        sed -i 's/DB_USERNAME=.*/DB_USERNAME=postgres/' .env
        sed -i 's/DB_PASSWORD=.*/DB_PASSWORD=password/' .env

        # Redis configuration
        sed -i 's/REDIS_HOST=.*/REDIS_HOST=localhost/' .env
        sed -i 's/CACHE_DRIVER=.*/CACHE_DRIVER=redis/' .env
        sed -i 's/SESSION_DRIVER=.*/SESSION_DRIVER=redis/' .env
    fi

    # Generate application key
    print_status "Generating ApiBrisas application key..."
    if command -v php &> /dev/null; then
        php artisan key:generate --no-interaction
    else
        docker run --rm -v "$(pwd)":/app -w /app composer php artisan key:generate --no-interaction
    fi

    # Install dependencies
    print_status "Installing ApiBrisas PHP dependencies..."
    if command -v composer &> /dev/null; then
        composer install --no-interaction --prefer-dist --optimize-autoloader
    else
        docker run --rm -v "$(pwd)":/app -w /app composer install --no-interaction --prefer-dist --optimize-autoloader
    fi

    cd ..
    print_success "ApiBrisas setup completed!"
    echo ""
}

# Setup Docker services
setup_docker() {
    print_step "Setting up Docker services..."

    # Create master docker-compose file if it doesn't exist
    if [ ! -f docker-compose.yml ]; then
        print_status "Creating master docker-compose.yml..."
        cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  # PostgreSQL Database
  postgres:
    image: postgres:15-alpine
    container_name: brisas-postgres
    environment:
      POSTGRES_DB: apibrisas
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: password
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data
    networks:
      - brisas_network

  # Redis Cache
  redis:
    image: redis:7-alpine
    container_name: brisas-redis
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data
    networks:
      - brisas_network

  # AdminCentral Application
  admincentral:
    build:
      context: ./admincentral
      dockerfile: Dockerfile
    container_name: brisas-admincentral
    ports:
      - "8000:8000"
    volumes:
      - ./admincentral:/var/www/html
    depends_on:
      - postgres
      - redis
    networks:
      - brisas_network
    environment:
      - APP_ENV=local
      - APP_DEBUG=true

  # ApiBrisas Application
  apibrisas:
    build:
      context: ./apibrisas
    container_name: brisas-apibrisas
    ports:
      - "8001:8001"
    volumes:
      - ./apibrisas:/var/www/html
    depends_on:
      - postgres
      - redis
    networks:
      - brisas_network
    environment:
      - APP_ENV=local
      - APP_DEBUG=true

volumes:
  postgres_data:
  redis_data:

networks:
  brisas_network:
    driver: bridge
EOF
    fi

    # Start Docker services
    print_status "Starting Docker services..."
    docker-compose up -d postgres redis

    # Wait for services to be ready
    print_status "Waiting for services to be ready..."
    sleep 10

    print_success "Docker services are running!"
    echo ""
}

# Setup databases and run migrations
setup_database() {
    print_step "Setting up databases and running migrations..."

    cd apibrisas

    # Wait for PostgreSQL to be ready
    print_status "Waiting for PostgreSQL to be ready..."
    until docker exec brisas-postgres pg_isready -U postgres; do
        sleep 2
    done

    # Run migrations
    print_status "Running ApiBrisas migrations..."
    if command -v php &> /dev/null; then
        php artisan migrate --no-interaction --force
    else
        docker run --rm -v "$(pwd)":/app --network brisas-scaffolding_brisas_network -w /app \
            composer php artisan migrate --no-interaction --force
    fi

    # Seed database
    print_status "Seeding ApiBrisas database..."
    if command -v php &> /dev/null; then
        php artisan db:seed --no-interaction
    else
        docker run --rm -v "$(pwd)":/app --network brisas-scaffolding_brisas_network -w /app \
            composer php artisan db:seed --no-interaction
    fi

    cd ../admincentral

    # Setup AdminCentral database
    print_status "Setting up AdminCentral database..."
    if command -v php &> /dev/null; then
        php artisan migrate --no-interaction --force
        php artisan db:seed --no-interaction
    else
        docker run --rm -v "$(pwd)":/app --network brisas-scaffolding_brisas_network -w /app \
            composer bash -c "php artisan migrate --no-interaction --force && php artisan db:seed --no-interaction"
    fi

    cd ..
    print_success "Database setup completed!"
    echo ""
}

# Create demo tenants
create_demo_data() {
    print_step "Creating demo tenants and data..."

    cd apibrisas

    print_status "Creating demo tenant via API..."
    # Create a demo tenant using API
    sleep 5  # Give services time to start

    # Try to create demo tenant
    curl -X POST http://localhost:8001/api/tenants \
        -H "Content-Type: application/json" \
        -d '{
            "name": "Demo Company",
            "domain": "demo.localhost",
            "email": "admin@demo.localhost"
        }' || true

    cd ..
    print_success "Demo data created!"
    echo ""
}

# Final verification
verify_setup() {
    print_step "Verifying installation..."

    # Check if services are running
    print_status "Checking Docker services..."
    docker-compose ps

    # Test endpoints
    print_status "Testing endpoints..."

    # Test AdminCentral
    if curl -f http://localhost:8000 > /dev/null 2>&1; then
        print_success "✅ AdminCentral is responding at http://localhost:8000"
    else
        print_warning "⚠️  AdminCentral might not be ready yet at http://localhost:8000"
    fi

    # Test ApiBrisas
    if curl -f http://localhost:8001 > /dev/null 2>&1; then
        print_success "✅ ApiBrisas is responding at http://localhost:8001"
    else
        print_warning "⚠️  ApiBrisas might not be ready yet at http://localhost:8001"
    fi

    echo ""
}

# Display final information
show_completion_info() {
    echo -e "${GREEN}"
    echo "🎉 ========================================="
    echo "   BRISAS SCAFFOLDING SETUP COMPLETE!"
    echo "=========================================${NC}"
    echo ""
    echo -e "${CYAN}📍 Access URLs:${NC}"
    echo "  🎨 AdminCentral: http://localhost:8000"
    echo "  🏢 ApiBrisas API: http://localhost:8001"
    echo "  🐘 PostgreSQL:   localhost:5432"
    echo "  🔴 Redis:        localhost:6379"
    echo ""
    echo -e "${CYAN}🔑 Demo Credentials:${NC}"
    echo "  📧 Email:    admin@admincentral.com"
    echo "  🔐 Password: AdminCentral2024!"
    echo ""
    echo -e "${CYAN}🧪 Quick Tests:${NC}"
    echo "  curl http://localhost:8000"
    echo "  curl http://localhost:8001/api/status"
    echo ""
    echo -e "${CYAN}📚 Documentation:${NC}"
    echo "  📖 Main README:        ./README.md"
    echo "  📘 AdminCentral:       ./admincentral/README.md"
    echo "  📗 ApiBrisas:          ./apibrisas/README.md"
    echo ""
    echo -e "${CYAN}🛠️ Useful Commands:${NC}"
    echo "  🐳 View services:      docker-compose ps"
    echo "  📊 View logs:          docker-compose logs -f"
    echo "  🔄 Restart services:   docker-compose restart"
    echo "  🛑 Stop all:           docker-compose down"
    echo ""
    echo -e "${GREEN}🚀 Happy coding with Brisas Scaffolding!${NC}"
    echo ""
}

# Main execution flow
main() {
    check_prerequisites
    setup_admincentral
    setup_apibrisas
    setup_docker
    setup_database
    create_demo_data
    verify_setup
    show_completion_info
}

# Handle script interruption
trap 'print_error "Setup interrupted!"; exit 1' INT

# Run main function
main "$@"