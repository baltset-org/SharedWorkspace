#!/bin/bash

echo "🔍 Проверка статуса BALTSET Setup"
echo "════════════════════════════════════════════"
echo ""

# Проверка токена
echo "1️⃣  GitHub Token:"
if [ -n "$GITHUB_TOKEN" ]; then
    echo "   ✅ Токен найден"
else
    echo "   ❌ Токен не найден"
    echo "   💡 Запустите: source .env.github"
fi
echo ""

# Проверка SSH
echo "2️⃣  SSH доступ к GitHub:"
if ssh -T git@github.com 2>&1 | grep -q "successfully authenticated"; then
    echo "   ✅ SSH настроен"
else
    echo "   ❌ SSH не настроен"
    echo "   💡 Запустите: ssh-add ~/.ssh/id_ed25519"
fi
echo ""

# Проверка репозиториев на GitHub
echo "3️⃣  Репозитории baltset-org:"
if [ -n "$GITHUB_TOKEN" ]; then
    REPOS=$(curl -s -H "Authorization: token $GITHUB_TOKEN" \
        "https://api.github.com/orgs/baltset-org/repos?per_page=100" | \
        grep -o '"name": "[^"]*"' | cut -d'"' -f4 | wc -l)
    echo "   📦 Найдено репозиториев: $REPOS"
    
    if [ "$REPOS" -ge 11 ]; then
        echo "   ✅ Все репозитории созданы"
    elif [ "$REPOS" -gt 0 ]; then
        echo "   ⚠️  Создано только $REPOS из 11"
    else
        echo "   ❌ Репозитории не созданы"
    fi
else
    echo "   ⏭️  Пропущено (нет токена)"
fi
echo ""

# Проверка локального workspace
echo "4️⃣  Локальный workspace:"
if [ -d ~/Documents/Projects/Github/SharedWorkspace ]; then
    echo "   ✅ SharedWorkspace найден"
    
    # Проверка Dev репозиториев
    if [ -d ~/Documents/Projects/Github/SharedWorkspace/Dev ]; then
        DEV_REPOS=$(ls -1 ~/Documents/Projects/Github/SharedWorkspace/Dev | wc -l)
        echo "   📁 Клонировано репозиториев: $DEV_REPOS"
    fi
else
    echo "   ❌ SharedWorkspace не найден"
    echo "   💡 Запустите: bash QUICK-SETUP.sh"
fi
echo ""

# Проверка electric-service-platform
echo "5️⃣  Electric Service Platform:"
if [ -d ~/Documents/Projects/Github/SharedWorkspace/Dev/electric-service-platform ]; then
    cd ~/Documents/Projects/Github/SharedWorkspace/Dev/electric-service-platform
    
    if [ -f package.json ]; then
        echo "   ✅ Код electro39.ru перенесён"
    else
        echo "   ⚠️  Репозиторий клонирован, но код не перенесён"
    fi
else
    echo "   ❌ Репозиторий не найден"
fi
echo ""

echo "════════════════════════════════════════════"
echo "✅ Проверка завершена"
echo ""
echo "💡 Следующие шаги:"
echo "   1. Если не все зелёные ✅, запустите: bash QUICK-SETUP.sh"
echo "   2. Откройте workspace: cd ~/Documents/Projects/Github/SharedWorkspace && cursor ."
echo "   3. Протестируйте AI: 'Используй контекст стратегии'"
echo ""
