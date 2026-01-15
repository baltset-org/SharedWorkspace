#!/bin/bash

# 🚀 BALTSET Quick Setup - Одна команда для полной настройки

set -e

echo "════════════════════════════════════════════════════════════════"
echo "🚀 BALTSET Workspace Setup"
echo "════════════════════════════════════════════════════════════════"
echo ""

# Проверка токена
if [ -z "$GITHUB_TOKEN" ]; then
    echo "⚠️  GitHub токен не найден"
    echo ""
    echo "Вариант 1: Экспортировать токен прямо сейчас"
    echo "   export GITHUB_TOKEN='your_token_here'"
    echo ""
    echo "Вариант 2: Использовать .env.github файл"
    echo "   1. Откройте .env.github"
    echo "   2. Вставьте ваш токен вместо YOUR_TOKEN_HERE"
    echo "   3. Запустите: source .env.github"
    echo "   4. Запустите этот скрипт снова"
    echo ""
    echo "📖 Как получить токен: https://github.com/settings/tokens/new"
    echo "   Scopes: repo, admin:org, workflow"
    echo ""
    exit 1
fi

echo "✅ GitHub токен найден"
echo ""

# Шаг 1: Создание репозиториев
echo "────────────────────────────────────────────────────────────────"
echo "📦 Шаг 1/5: Создание GitHub репозиториев"
echo "────────────────────────────────────────────────────────────────"
echo ""
bash setup/create-repos-api.sh
echo ""

# Шаг 2: Клонирование SharedWorkspace
echo "────────────────────────────────────────────────────────────────"
echo "📥 Шаг 2/5: Клонирование SharedWorkspace"
echo "────────────────────────────────────────────────────────────────"
echo ""

cd ~/Documents/Projects/Github

if [ -d "SharedWorkspace" ]; then
    echo "⚠️  Директория SharedWorkspace уже существует"
    read -p "Удалить и клонировать заново? (y/n) " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        rm -rf SharedWorkspace
        git clone git@github.com:baltset-org/SharedWorkspace.git
    else
        echo "Пропускаем клонирование"
    fi
else
    git clone git@github.com:baltset-org/SharedWorkspace.git
fi

cd SharedWorkspace
echo ""

# Шаг 3: Копирование конфигурации
echo "────────────────────────────────────────────────────────────────"
echo "📋 Шаг 3/5: Копирование конфигурации workspace"
echo "────────────────────────────────────────────────────────────────"
echo ""

cp -r /Users/user/Documents/Projects/Github/baltset-ai-workspace/* .
cp /Users/user/Documents/Projects/Github/baltset-ai-workspace/.cursorrules .
cp /Users/user/Documents/Projects/Github/baltset-ai-workspace/.env.github .

if [ -f README-BALTSET.md ]; then
    rm -f README.md
    mv README-BALTSET.md README.md
    echo "✅ Использован BALTSET README"
fi

git add .
git commit -m "Initial BALTSET workspace setup with AI configuration" || echo "Нечего коммитить"
git push origin main || echo "Уже на сервере"

echo ""

# Шаг 4: Клонирование остальных репозиториев
echo "────────────────────────────────────────────────────────────────"
echo "📦 Шаг 4/5: Клонирование всех репозиториев"
echo "────────────────────────────────────────────────────────────────"
echo ""

bash setup/clone-baltset-repos.sh
echo ""

# Шаг 5: Перенос существующего кода
echo "────────────────────────────────────────────────────────────────"
echo "📤 Шаг 5/5: Перенос существующего кода electric-service"
echo "────────────────────────────────────────────────────────────────"
echo ""

if [ -d "/Users/user/Documents/Projects/Github/balt-set.ru/electric-service-automation-main" ]; then
    cd Dev/electric-service-platform

    echo "Копирование файлов..."
    cp -r /Users/user/Documents/Projects/Github/balt-set.ru/electric-service-automation-main/* .

    echo "Коммит изменений..."
    git add .
    git commit -m "Import existing electric service platform (electro39.ru)" || echo "Нечего коммитить"

    echo "Push в GitHub..."
    git push origin main || echo "Уже на сервере"

    cd ../..
    echo "✅ Код перенесён"
else
    echo "⚠️  Директория с кодом не найдена, пропускаем"
fi

echo ""
echo "════════════════════════════════════════════════════════════════"
echo "✅ Настройка завершена!"
echo "════════════════════════════════════════════════════════════════"
echo ""
echo "🎯 Что дальше:"
echo ""
echo "1. Откройте workspace в Cursor:"
echo "   cd ~/Documents/Projects/Github/SharedWorkspace"
echo "   cursor ."
echo ""
echo "2. Протестируйте AI:"
echo '   "Используй контекст стратегии"'
echo '   "Проанализируй рынок электроуслуг в Калининграде"'
echo ""
echo "3. Начните разработку:"
echo "   - Frontend: Dev/electric-service-platform/src"
echo "   - Backend: Dev/electric-service-platform/backend"
echo "   - Документация: Docs/"
echo ""
echo "📚 Полная документация: START-HERE-BALTSET.md"
echo ""
