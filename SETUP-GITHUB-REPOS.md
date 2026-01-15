# 🚀 Настройка GitHub репозиториев для baltset-org

## Шаг 1: Создайте Personal Access Token

1. Перейдите на https://github.com/settings/tokens/new
2. Заполните:
   - **Note**: `BALTSET Workspace Setup`
   - **Expiration**: `90 days` (или больше)
   - **Scopes**: Выберите:
     - ✅ `repo` (Full control of private repositories)
     - ✅ `admin:org` (Full control of orgs and teams)
     - ✅ `workflow` (Update GitHub Action workflows)

3. Нажмите **Generate token**
4. **ВАЖНО**: Скопируйте токен сразу (он больше не отобразится!)

## Шаг 2: Экспортируйте токен

```bash
# Замените YOUR_TOKEN_HERE на ваш токен
export GITHUB_TOKEN='YOUR_TOKEN_HERE'
```

## Шаг 3: Создайте все репозитории

```bash
cd /Users/user/Documents/Projects/Github/baltset-ai-workspace
bash setup/create-repos-api.sh
```

Скрипт создаст 11 репозиториев:
1. ✅ SharedWorkspace - Главный workspace
2. ✅ electric-service-platform - electro39.ru
3. ✅ baltset-website - baltset.ru
4. ✅ client-portal - Клиентский портал
5. ✅ executor-app - Приложение для исполнителей
6. ✅ admin-dashboard - Админ панель
7. ✅ analytics-service - Аналитика
8. ✅ ai-integration - AI интеграция
9. ✅ notification-service - Уведомления
10. ✅ payment-gateway - Платежи
11. ✅ shared-components - UI компоненты

## Шаг 4: Клонируйте SharedWorkspace

```bash
cd ~/Documents/Projects/Github
git clone git@github.com:baltset-org/SharedWorkspace.git
cd SharedWorkspace
```

## Шаг 5: Скопируйте файлы workspace

```bash
# Копируем все файлы
cp -r /Users/user/Documents/Projects/Github/baltset-ai-workspace/* .
cp /Users/user/Documents/Projects/Github/baltset-ai-workspace/.cursorrules .

# Используем BALTSET README
rm README.md
mv README-BALTSET.md README.md
```

## Шаг 6: Закоммитьте и запушьте

```bash
git add .
git commit -m "Initial BALTSET workspace setup"
git push origin main
```

## Шаг 7: Клонируйте остальные репозитории

```bash
# Из директории SharedWorkspace
bash setup/clone-all-repos.sh
```

## Шаг 8: Откройте в Cursor

```bash
cursor .
```

## 🧪 Тестирование AI

После открытия workspace в Cursor, протестируйте:

```
Используй контекст стратегии
```

```
Проанализируй рынок электроуслуг в Калининграде
```

---

## ❓ Проблемы?

### Если репозитории уже существуют
Скрипт пропустит их с сообщением "⚠️ Уже существует"

### Если ошибка авторизации
Проверьте:
1. Токен экспортирован: `echo $GITHUB_TOKEN`
2. Токен имеет правильные scopes
3. Вы добавлены в организацию baltset-org

### Если нужно удалить репозитории
Используйте веб-интерфейс GitHub:
`Settings → Danger Zone → Delete this repository`

---

## 📝 Что дальше?

После настройки workspace:

1. **Перенести electric-service-automation-main**
   ```bash
   cd electric-service-platform
   cp -r /Users/user/Documents/Projects/Github/balt-set.ru/electric-service-automation-main/* .
   git add .
   git commit -m "Import electric service platform"
   git push
   ```

2. **Настроить CI/CD** для автоматического деплоя

3. **Интегрировать AI** для обработки заявок

4. **Запустить аналитику** для отслеживания конверсий
