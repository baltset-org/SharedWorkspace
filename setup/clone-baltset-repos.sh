#!/bin/bash

# Ensure we're using bash
if [ -z "$BASH_VERSION" ]; then
    echo "❌ This script requires bash. Please run with: bash setup/clone-baltset-repos.sh"
    exit 1
fi

# GitHub organization name for BALTSET
ORG="baltset-org"

# Development repository names (BALTSET products/services)
DEV_REPOS=(
    "electric-service-platform"
    "baltset-website"
    "client-portal"
    "executor-app"
    "admin-dashboard"
    "analytics-service"
    "ai-integration"
    "notification-service"
    "payment-gateway"
    "shared-components"
)

echo "🚀 Клонирование репозиториев BALTSET..."
echo ""

# Set up workspace .gitignore if it doesn't exist
if [ ! -f ".gitignore" ] && [ -f ".gitignore.template" ]; then
    echo "📝 Настройка workspace .gitignore..."
    cp .gitignore.template .gitignore
    echo "   ✅ Скопирован .gitignore.template в .gitignore"
    echo ""
fi

# Create main organizational folders
echo "📁 Создание структуры каталогов..."
mkdir -p Dev
mkdir -p Projects
mkdir -p Docs

echo "   ✅ Созданы основные каталоги"
echo ""

# Clone dev repositories into /Dev folder
echo "📦 Клонирование репозиториев разработки..."
for repo in "${DEV_REPOS[@]}"; do
    if [ -d "Dev/$repo" ]; then
        echo "   ⏭️  Пропущен $repo (уже существует)"
    else
        echo "   📥 Клонирование $repo..."
        if git clone "git@github.com:$ORG/$repo.git" "Dev/$repo" 2>/dev/null; then
            echo "   ✅ $repo"
        else
            echo "   ⚠️  Не удалось клонировать $repo (возможно, репозиторий ещё не создан)"
        fi
    fi
done

echo ""
echo "✅ Настройка завершена!"
echo ""
echo "📋 Структура workspace:"
echo "   📁 Dev/          - Репозитории для разработки"
echo "   📁 Projects/     - Проектная документация"
echo "   📁 Docs/         - Общая документация"
echo ""
echo "🎯 Следующие шаги:"
echo ""
echo "1. Перенести существующий код электросервиса:"
echo "   cd Dev/electric-service-platform"
echo "   cp -r /Users/user/Documents/Projects/Github/balt-set.ru/electric-service-automation-main/* ."
echo "   git add ."
echo "   git commit -m 'Import existing electric service platform'"
echo "   git push"
echo ""
echo "2. Открыть workspace в Cursor:"
echo "   cursor ."
echo ""
echo "3. Протестировать AI с контекстом:"
echo '   "Используй контекст стратегии"'
echo '   "Проанализируй рынок электроуслуг в Калининграде"'
echo ""
