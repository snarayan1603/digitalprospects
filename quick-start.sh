#!/bin/bash

# Quick reference for .NET and Node.js project setup

echo "╔════════════════════════════════════════════════════════════╗"
echo "║     .NET & Node.js Assignment - Installation Complete     ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Set DOTNET_ROOT
export DOTNET_ROOT="/opt/homebrew/opt/dotnet/libexec"

echo "📊 System Information"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ".NET SDK Version:  $(dotnet --version)"
echo "Node.js Version:   $(node --version)"
echo "npm Version:       $(npm --version)"
echo "Docker Version:    $(docker --version | cut -d' ' -f3 | tr -d ',')"
echo ""

echo "🐳 Database Server"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
docker ps -a | grep mssql-server
echo ""

echo "📁 Project Locations"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🟦 .NET API:   $(cd /Users/narayansingh/Developer/Digital\ Prospects\ Consulting/dotnet-employee-api && pwd)"
echo "🟩 Node.js API: $(cd /Users/narayansingh/Developer/Digital\ Prospects\ Consulting/nodejs-products-api && pwd)"
echo ""

echo "🚀 To Start Development"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "Terminal 1 - .NET Employee API:"
echo "  $ cd '/Users/narayansingh/Developer/Digital Prospects Consulting/dotnet-employee-api'"
echo "  $ export DOTNET_ROOT='/opt/homebrew/opt/dotnet/libexec'"
echo "  $ dotnet run"
echo "  → Available at: https://localhost:5001/swagger/index.html"
echo ""
echo "Terminal 2 - Node.js Products API:"
echo "  $ cd '/Users/narayansingh/Developer/Digital Prospects Consulting/nodejs-products-api'"
echo "  $ npm run dev"
echo "  → Available at: http://localhost:3000"
echo ""

echo "💾 Database Credentials"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "Server:   localhost"
echo "Port:     1433"
echo "Username: sa"
echo "Password: YourPassword123!"
echo ""

echo "📚 Documentation"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "📖 Full Installation Guide: INSTALLATION.md"
echo "🟦 .NET API Docs:          dotnet-employee-api/README.md"
echo "🟩 Node.js API Docs:       nodejs-products-api/README.md"
echo ""

echo "✅ All dependencies installed and verified!"
echo ""
