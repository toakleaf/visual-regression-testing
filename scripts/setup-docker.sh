#!/bin/bash

# setup-docker.sh - Automatically configure Docker environment for visual regression testing
# This script handles Docker Desktop vs Colima detection and setup automatically

set -e  # Exit on any error

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}🐳 Setting up Docker environment for visual regression testing...${NC}"

# Function to check if Docker is responding
check_docker() {
    docker info &>/dev/null
}

# Function to check if Colima is installed
colima_installed() {
    command -v colima &>/dev/null
}

# Function to check if Colima is running
colima_running() {
    colima status &>/dev/null && [[ $(colima status 2>/dev/null | grep -c "colima is running") -gt 0 ]]
}

# Function to install Colima
install_colima() {
    echo -e "${YELLOW}📦 Installing Colima via Homebrew...${NC}"
    if command -v brew &>/dev/null; then
        brew install colima
    else
        echo -e "${RED}❌ Homebrew not found. Please install Homebrew first: https://brew.sh${NC}"
        exit 1
    fi
}

# Function to setup Colima context
setup_colima_context() {
    # Check if colima context already exists
    if ! docker context ls | grep -q "colima"; then
        echo -e "${BLUE}🔧 Creating Docker context for Colima...${NC}"
        docker context create colima --docker "host=unix://$HOME/.colima/default/docker.sock" &>/dev/null || true
    fi
    
    # Use colima context
    docker context use colima &>/dev/null || true
    echo -e "${GREEN}✅ Using Colima Docker context${NC}"
}

# Function to setup required directories
setup_directories() {
    echo -e "${BLUE}📁 Setting up required directories...${NC}"
    
    # Find and fix permissions for any existing __screenshots__ directories
    if command -v find &>/dev/null; then
        find src -type d -name "__screenshots__" -exec chmod -R 755 {} + 2>/dev/null || true
        screenshots_count=$(find src -type d -name "__screenshots__" 2>/dev/null | wc -l)
        if [ "$screenshots_count" -gt 0 ]; then
            echo -e "${BLUE}   Found and fixed permissions for ${screenshots_count} __screenshots__ directories${NC}"
        fi
    fi
    
    echo -e "${GREEN}✅ Directories ready${NC}"
}

# Function to fix screenshot permissions after tests (for newly created dirs)
fix_screenshot_permissions() {
    echo -e "${BLUE}🔧 Fixing permissions for any new screenshot directories...${NC}"
    if command -v find &>/dev/null; then
        find src -type d -name "__screenshots__" -exec chmod -R 755 {} + 2>/dev/null || true
    fi
}

# Main setup logic
main() {
    # Handle fix-permissions command
    if [[ "${1:-}" == "fix-permissions" ]]; then
        fix_screenshot_permissions
        exit 0
    fi
    
    # Setup required directories first
    setup_directories
    
    # First, try current Docker setup
    if check_docker; then
        current_context=$(docker context show 2>/dev/null || echo "unknown")
        echo -e "${GREEN}✅ Docker is already working (context: ${current_context})${NC}"
        exit 0
    fi

    echo -e "${YELLOW}⚠️  Docker not responding, checking available options...${NC}"

    # Check if Colima is installed
    if colima_installed; then
        echo -e "${BLUE}📦 Colima is installed${NC}"
        
        # Check if Colima is running
        if colima_running; then
            echo -e "${GREEN}✅ Colima is running${NC}"
            setup_colima_context
        else
            echo -e "${YELLOW}🚀 Starting Colima...${NC}"
            colima start
            echo -e "${GREEN}✅ Colima started successfully${NC}"
            setup_colima_context
        fi
    else
        # Colima not installed, check for Docker Desktop
        if docker context ls 2>/dev/null | grep -q "default"; then
            echo -e "${YELLOW}🐋 Trying Docker Desktop...${NC}"
            docker context use default &>/dev/null || true
            
            if check_docker; then
                echo -e "${GREEN}✅ Using Docker Desktop${NC}"
                exit 0
            fi
        fi
        
        # Neither working, install Colima
        echo -e "${BLUE}📦 Neither Docker Desktop nor Colima detected${NC}"
        echo -e "${BLUE}🚀 Installing and setting up Colima (lightweight Docker alternative)...${NC}"
        
        install_colima
        
        echo -e "${YELLOW}🚀 Starting Colima...${NC}"
        colima start
        
        setup_colima_context
        echo -e "${GREEN}✅ Colima installed and configured successfully!${NC}"
    fi

    # Final verification
    if check_docker; then
        current_context=$(docker context show 2>/dev/null || echo "unknown")
        echo -e "${GREEN}🎉 Docker environment ready! (Using: ${current_context})${NC}"
        echo -e "${BLUE}💡 You can now run: pnpm run test:docker${NC}"
    else
        echo -e "${RED}❌ Failed to set up Docker environment${NC}"
        echo -e "${YELLOW}💡 Please check your setup manually or create an issue${NC}"
        exit 1
    fi
}

main "$@"