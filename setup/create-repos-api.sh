#!/bin/bash

# Скрипт для создания GitHub репозиториев через API
# Использует Personal Access Token вместо gh CLI

set -e

ORG_NAME="baltset-org"

echo "🚀 Создание репозиториев для организации ${ORG_NAME}"
echo ""

# Проверяем наличие токена
if [ -z "$GITHUB_TOKEN" ]; then
    echo "❌ Ошибка: Переменная окружения GITHUB_TOKEN не установлена"
    echo ""
    echo "Создайте Personal Access Token:"
    echo "1. Перейдите на https://github.com/settings/tokens/new"
    echo "2. Выберите scopes: repo, admin:org"
    echo "3. Создайте токен и экспортируйте его:"
    echo "   export GITHUB_TOKEN='your_token_here'"
    echo ""
    exit 1
fi

# Список репозиториев
declare -A REPOS=(
    ["SharedWorkspace"]="Главный workspace со всеми конфигурациями и документацией"
    ["electric-service-platform"]="Основная платформа электроуслуг (electro39.ru)"
    ["baltset-website"]="Корпоративный сайт БАЛТСЕТЬ (baltset.ru)"
    ["client-portal"]="Клиентский портал для управления заявками"
    ["executor-app"]="Мобильное приложение для исполнителей"
    ["admin-dashboard"]="Административная панель управления"
    ["analytics-service"]="Сервис аналитики и отчетности"
    ["ai-integration"]="AI интеграция (Claude, GPT) для автоматизации"
    ["notification-service"]="Сервис уведомлений (Email, SMS, Push)"
    ["payment-gateway"]="Интеграция платежных систем"
    ["shared-components"]="Общие React компоненты и UI библиотека"
)

# Функция для создания репозитория
create_repo() {
    local repo_name=$1
    local description=$2

    echo "📦 Создание репозитория: ${repo_name}"

    response=$(curl -s -w "\n%{http_code}" -X POST \
        -H "Authorization: token ${GITHUB_TOKEN}" \
        -H "Accept: application/vnd.github.v3+json" \
        "https://api.github.com/orgs/${ORG_NAME}/repos" \
        -d "{
            \"name\": \"${repo_name}\",
            \"description\": \"${description}\",
            \"private\": false,
            \"auto_init\": true,
            \"gitignore_template\": \"Node\"
        }")

    http_code=$(echo "$response" | tail -n1)
    body=$(echo "$response" | sed '$d')

    if [ "$http_code" -eq 201 ]; then
        echo "   ✅ Создан: https://github.com/${ORG_NAME}/${repo_name}"
    elif [ "$http_code" -eq 422 ]; then
        echo "   ⚠️  Уже существует: ${repo_name}"
    else
        echo "   ❌ Ошибка (${http_code}): ${body}"
    fi
}

# Создаём все репозитории
for repo in "${!REPOS[@]}"; do
    create_repo "$repo" "${REPOS[$repo]}"
    sleep 1  # Задержка между запросами
done

echo ""
echo "✅ Процесс завершён!"
echo ""
echo "📋 Следующие шаги:"
echo "1. Клонировать SharedWorkspace:"
echo "   git clone git@github.com:${ORG_NAME}/SharedWorkspace.git"
echo ""
echo "2. Скопировать файлы workspace:"
echo "   cd SharedWorkspace"
echo "   cp -r /Users/user/Documents/Projects/Github/baltset-ai-workspace/* ."
echo "   cp /Users/user/Documents/Projects/Github/baltset-ai-workspace/.cursorrules ."
echo ""
echo "3. Использовать BALTSET README:"
echo "   rm README.md"
echo "   mv README-BALTSET.md README.md"
echo ""
echo "4. Закоммитить и запушить:"
echo "   git add ."
echo "   git commit -m 'Initial BALTSET workspace setup'"
echo "   git push origin main"
echo ""
echo "5. Клонировать остальные репозитории:"
echo "   bash setup/clone-all-repos.sh"
