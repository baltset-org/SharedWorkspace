#!/bin/bash

# БАЛТСЕТЬ - Update All Repositories Script
# This script pulls latest changes from all repositories

# Color codes
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${BLUE}🔄 Updating all БАЛТСЕТЬ repositories...${NC}"
echo ""

BASE_DIR=$(pwd)
updated=0
failed=0

# Update main workspace
echo -e "${BLUE}Updating SharedWorkspace...${NC}"
git pull
if [ $? -eq 0 ]; then
    echo -e "${GREEN}✅ Updated${NC}"
    ((updated++))
else
    echo -e "${RED}❌ Failed${NC}"
    ((failed++))
fi
echo ""

# Update Docs repositories
if [ -d "Docs" ]; then
    echo -e "${BLUE}Updating Docs repositories...${NC}"
    for dir in Docs/*/; do
        if [ -d "$dir/.git" ]; then
            echo -e "  Updating ${YELLOW}$(basename "$dir")${NC}..."
            cd "$dir"
            git pull
            if [ $? -eq 0 ]; then
                echo -e "  ${GREEN}✅ Updated${NC}"
                ((updated++))
            else
                echo -e "  ${RED}❌ Failed${NC}"
                ((failed++))
            fi
            cd "$BASE_DIR"
        fi
    done
    echo ""
fi

# Update Dev repositories
if [ -d "Dev" ]; then
    echo -e "${BLUE}Updating Dev repositories...${NC}"
    for dir in Dev/*/; do
        if [ -d "$dir/.git" ]; then
            echo -e "  Updating ${YELLOW}$(basename "$dir")${NC}..."
            cd "$dir"
            git pull
            if [ $? -eq 0 ]; then
                echo -e "  ${GREEN}✅ Updated${NC}"
                ((updated++))
            else
                echo -e "  ${RED}❌ Failed${NC}"
                ((failed++))
            fi
            cd "$BASE_DIR"
        fi
    done
    echo ""
fi

# Update Projects repositories
if [ -d "Projects" ]; then
    echo -e "${BLUE}Updating Projects repositories...${NC}"
    for dir in Projects/*/; do
        if [ -d "$dir/.git" ]; then
            echo -e "  Updating ${YELLOW}$(basename "$dir")${NC}..."
            cd "$dir"
            git pull
            if [ $? -eq 0 ]; then
                echo -e "  ${GREEN}✅ Updated${NC}"
                ((updated++))
            else
                echo -e "  ${RED}❌ Failed${NC}"
                ((failed++))
            fi
            cd "$BASE_DIR"
        fi
    done
    echo ""
fi

# Summary
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}✅ Update Complete!${NC}"
echo ""
echo "Summary:"
echo -e "  ${GREEN}✅ Updated: $updated${NC}"
echo -e "  ${RED}❌ Failed: $failed${NC}"
echo ""
echo -e "${BLUE}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
