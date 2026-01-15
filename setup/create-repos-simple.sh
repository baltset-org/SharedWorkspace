#!/bin/bash

# Скрипт для создания GitHub репозиториев через API

set -e

ORG_NAME="baltset-org"

echo "🚀 Создание репозиториев для организации ${ORG_NAME}"
echo ""

# Проверяем наличие токена
if [ -z "$GITHUB_TOKEN" ]; then
    echo "❌ Ошибка: Переменная окружения GITHUB_TOKEN не установлена"
    exit 1
fi

echo "✅ GitHub токен найден"
echo ""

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
        echo "   ❌ Ошибка (${http_code})"
    fi

    sleep 1
}

# Создаём все репозитории
create_repo "SharedWorkspace" "Главный workspace со всеми конфигурациями и документацией"
create_repo "electric-service-platform" "Основная платформа электроуслуг (electro39.ru)"
create_repo "baltset-website" "Корпоративный сайт БАЛТСЕТЬ (baltset.ru)"
create_repo "client-portal" "Клиентский портал для управления заявками"
create_repo "executor-app" "Мобильное приложение для исполнителей"
create_repo "admin-dashboard" "Административная панель управления"
create_repo "analytics-service" "Сервис аналитики и отчетности"
create_repo "ai-integration" "AI интеграция (Claude, GPT) для автоматизации"
create_repo "notification-service" "Сервис уведомлений (Email, SMS, Push)"
create_repo "payment-gateway" "Интеграция платежных систем"
create_repo "shared-components" "Общие React компоненты и UI библиотека"

echo ""
echo "✅ Создание репозиториев завершено!"
echo ""
