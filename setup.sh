#!/bin/bash

# Setup script for installing all dependencies for .NET and Node.js projects

echo "🚀 Starting installation of .NET and Node.js dependencies..."
echo ""

# Export DOTNET_ROOT for macOS
export DOTNET_ROOT="/opt/homebrew/opt/dotnet/libexec"
export PATH="$DOTNET_ROOT:$PATH"

# Check if .NET is installed
if ! command -v dotnet &> /dev/null; then
    echo "❌ .NET SDK not found. Please install it using: brew install dotnet"
    exit 1
fi

echo "✅ .NET SDK found: $(dotnet --version)"
echo ""

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js not found. Please install it using: brew install node"
    exit 1
fi

echo "✅ Node.js found: $(node --version)"
echo "✅ npm found: $(npm --version)"
echo ""

# Check if Docker is installed
if ! command -v docker &> /dev/null; then
    echo "❌ Docker not found. Please install Docker Desktop from https://www.docker.com/products/docker-desktop"
    exit 1
fi

echo "✅ Docker found: $(docker --version)"
echo ""

# Start MS SQL Server in Docker
echo "📦 Starting MS SQL Server in Docker..."
docker ps | grep -q mssql-server
if [ $? -ne 0 ]; then
    echo "🔄 Starting mssql-server container..."
    docker run -e ACCEPT_EULA=Y -e SA_PASSWORD=YourPassword123! \
      -p 1433:1433 \
      --name mssql-server \
      -d mcr.microsoft.com/mssql/server:2022-latest || echo "⚠️  Container may already exist"
    echo "⏳ Waiting for SQL Server to start..."
    sleep 15
fi

# Verify SQL Server is running
docker ps | grep -q mssql-server
if [ $? -eq 0 ]; then
    echo "✅ MS SQL Server is running"
else
    echo "❌ Failed to start MS SQL Server"
    exit 1
fi
echo ""

# Setup .NET project
echo "📦 Setting up .NET Employee API..."
cd "$(dirname "$0")/dotnet-employee-api" || exit 1
dotnet restore
dotnet build
echo "✅ .NET project setup complete"
echo ""

# Setup Node.js project
echo "📦 Setting up Node.js Products API..."
cd "$(dirname "$0")/nodejs-products-api" || exit 1
npm install
echo "✅ Node.js project setup complete"
echo ""

echo "🎉 Installation complete!"
echo ""
echo "📝 Next steps:"
echo "1. Update connection strings in both projects (if needed)"
echo "2. Run .NET: cd dotnet-employee-api && dotnet run"
echo "3. Run Node.js: cd nodejs-products-api && npm run dev"
echo ""
echo "🐳 SQL Server Details:"
echo "   Host: localhost"
echo "   Port: 1433"
echo "   Username: sa"
echo "   Password: YourPassword123!"
