#!/bin/bash

# БАЛТСЕТЬ - GitHub Repositories Creation Script
# This script creates all necessary repositories for the AI workspace

# Color codes for output
GREEN='\033[0#32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

echo -e "${BLUE}🚀 БАЛТСЕТЬ GitHub Repositories Setup${NC}"
echo ""

# Configuration
ORG_NAME="baltset-org"  # Change this to your organization name

echo -e "${YELLOW}📋 Configuration:${NC}"
echo "  Organization: $ORG_NAME"
echo ""

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo -e "${RED}❌ GitHub CLI (gh) is not installed${NC}"
    echo ""
    echo "Install it with:"
    echo "  Mac: brew install gh"
    echo "  Windows: choco install gh"
    echo "  Or download from: https://cli.github.com"
    echo ""
    exit 1
fi

# Check if authenticated
echo -e "${BLUE}🔐 Checking GitHub authentication...${NC}"
if ! gh auth status &> /dev/null; then
    echo -e "${YELLOW}⚠️  Not authenticated. Running gh auth login...${NC}"
    gh auth login
else
    echo -e "${GREEN}✅ Already authenticated${NC}"
fi

echo ""
echo -e "${BLUE}📦 Creating repositories...${NC}"
echo ""

# Array of repositories to create
declare -a repos=(
    "SharedWorkspace:Main workspace and configuration"
    "Strategy:Strategic planning and competitive intelligence"
    "Product:Product roadmap and specifications"
    "Operations:Operational processes and metrics"
    "Marketing:Marketing campaigns and sales processes"
    "Finance:Financial models and projections"
    "Dev-ElectricalService:Main web application (electric-service-automation)"
    "Dev-TelegramBots:Telegram bots (promo_bot, vinyl_bot)"
    "Dev-AIplatform:AI Service Platform"
    "Projects-Clients:Client projects and orders"
    "Projects-Internal:Internal projects and initiatives"
)

# Counter for created repos
created=0
skipped=0
failed=0

# Create each repository
for repo_info in "${repos[@]}"; do
    IFS=':' read -r repo_name repo_desc <<< "$repo_info"
    
    echo -e "${BLUE}Creating${NC} $ORG_NAME/$repo_name..."
    
    # Try to create the repository
    if gh repo create "$ORG_NAME/$repo_name" --private --description "$repo_desc" 2>/dev/null; then
        echo -e "  ${GREEN}✅ Created successfully${NC}"
        ((created++))
    else
        # Check if it already exists
        if gh repo view "$ORG_NAME/$repo_name" &> /dev/null; then
            echo -e "  ${YELLOW}⏭️  Already exists, skipping${NC}"
            ((skipped++))
        else
            echo -e "  ${RED}❌ Failed to create${NC}"
            ((failed++))
        fi
    fi
    echo ""
done

# Summary
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ Setup Complete!${NC}"
echo ""
echo -e "Summary:"
echo -e "  ${GREEN}✅ Created: $created${NC}"
echo -e "  ${YELLOW}⏭️  Skipped (already exist): $skipped${NC}"
echo -e "  ${RED}❌ Failed: $failed${NC}"
echo ""

if [ $created -gt 0 ] || [ $skipped -gt 0 ]; then
    echo -e "${BLUE}📋 Next steps:${NC}"
    echo ""
    echo -e "1. Clone the main workspace:"
    echo -e "   ${YELLOW}git clone git@github.com:$ORG_NAME/SharedWorkspace.git${NC}"
    echo ""
    echo -e "2. Copy template files:"
    echo -e "   ${YELLOW}cd SharedWorkspace${NC}"
    echo -e "   ${YELLOW}cp -r /path/to/baltset-ai-workspace/* .${NC}"
    echo ""
    echo -e "3. Run setup script:"
    echo -e "   ${YELLOW}bash setup/clone-baltset-repos.sh${NC}"
    echo ""
    echo -e "4. Open in Cursor and start working!"
    echo ""
fi

echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# List all repositories
echo ""
echo -e "${BLUE}📁 Your repositories:${NC}"
echo ""
gh repo list "$ORG_NAME" --limit 20

echo ""
echo -e "${GREEN}🎉 Happy AI-first working!${NC}"

