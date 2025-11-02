#!/bin/bash

# Professional Technical Documentation Skill Installer for macOS/Linux

set -e

echo "📚 Professional Technical Documentation Skill Installer"
echo "========================================================="
echo ""

# Detect OS and set Claude skills directory
if [[ "$OSTYPE" == "darwin"* ]]; then
    SKILLS_DIR="$HOME/Library/Application Support/Claude/skills"
    OS_NAME="macOS"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    SKILLS_DIR="$HOME/.config/claude/skills"
    OS_NAME="Linux"
else
    echo "❌ Unsupported OS: $OSTYPE"
    echo "Please manually copy documentation.md to your Claude skills directory"
    exit 1
fi

echo "🖥️  Detected OS: $OS_NAME"
echo "📂 Target directory: $SKILLS_DIR"
echo ""

# Create skills directory if it doesn't exist
if [ ! -d "$SKILLS_DIR" ]; then
    echo "📁 Creating skills directory..."
    mkdir -p "$SKILLS_DIR"
    echo "✅ Directory created"
else
    echo "✅ Skills directory exists"
fi

# Check if skill already exists
if [ -f "$SKILLS_DIR/documentation.md" ]; then
    echo ""
    echo "⚠️  Skill already exists. Overwrite? (y/N)"
    read -r response
    if [[ ! "$response" =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
fi

# Copy skill file
echo ""
echo "📋 Installing skill..."
if [ -f "documentation.md" ]; then
    cp documentation.md "$SKILLS_DIR/documentation.md"
    echo "✅ Skill file copied"
else
    echo "❌ Error: documentation.md not found in current directory"
    echo "Please run this script from the DocumentationSkill directory"
    exit 1
fi

echo ""
echo "🎉 Installation complete!"
echo "📍 Installed to: $SKILLS_DIR/documentation.md"
echo ""
echo "🚀 Usage:"
echo "   1. Open Claude Code"
echo "   2. Type: 'Load the documentation skill'"
echo "   3. Start documenting: 'Document this API endpoint...'"
echo ""
echo "📚 For more information, see README.md"
echo ""
