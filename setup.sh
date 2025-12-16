#!/bin/bash

echo "🚀 Setting up Auth Service..."

# Navigate to auth-service directory
cd auth-service

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Check if .env exists, if not copy from .env.example
if [ ! -f .env ]; then
    echo "📝 Creating .env file..."
    cp .env.example .env
    echo "⚠️  Please update .env with your configuration"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. Make sure PostgreSQL is running (or use Docker Compose)"
echo "2. Update .env with your database credentials"
echo "3. Run 'npm run start:dev' to start the development server"
echo ""
echo "Or use Docker:"
echo "   docker-compose up -d"
echo ""
echo "API Documentation will be available at:"
echo "   http://localhost:3001/api/docs"
echo ""
