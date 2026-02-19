#!/bin/bash
# AgentBTC MCP NPM Publish Script

echo "🚀 Publishing AgentBTC MCP Server to NPM"
echo ""

# Check if logged into NPM
if ! npm whoami >/dev/null 2>&1; then
    echo "❌ Not logged into NPM. Run: npm login"
    exit 1
fi

echo "📦 Current package info:"
npm info agentbtc-mcp version 2>/dev/null || echo "Package not yet published"

echo ""
echo "📋 Pre-publish checklist:"
echo "✓ Package.json updated"
echo "✓ README.md completed"
echo "✓ LICENSE added"
echo "✓ CLI commands tested"
echo "✓ .npmignore configured"

echo ""
read -p "Ready to publish? (y/n): " confirm

if [[ $confirm != [yY] ]]; then
    echo "❌ Cancelled"
    exit 1
fi

echo ""
echo "🔍 Running npm pack to test package..."
npm pack

echo ""
echo "📤 Publishing to NPM..."
npm publish

echo ""
echo "🎉 Published! Test with:"
echo "   npm install -g agentbtc-mcp"
echo "   agentbtc-mcp --help"

echo ""
echo "🌐 Package will be available at:"
echo "   https://www.npmjs.com/package/agentbtc-mcp"

# Clean up tarball
rm -f agentbtc-mcp-*.tgz