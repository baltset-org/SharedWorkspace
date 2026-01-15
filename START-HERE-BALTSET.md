# 🚀 BALTSET GitHub Setup - Полное руководство

## ✅ Предварительные требования

- [x] Организация `baltset-org` создана на GitHub
- [ ] У вас есть доступ к организации (owner/admin)
- [ ] Git настроен с SSH ключами

---

## 📋 Быстрый старт (5-10 минут)

### Шаг 1: Получите GitHub Personal Access Token

1. Откройте https://github.com/settings/tokens/new
2. Настройте токен:
   - **Note**: `BALTSET Workspace Automation`
   - **Expiration**: `90 days`
   - **Select scopes**:
     - ✅ `repo` (Full control of private repositories)
     - ✅ `admin:org` (Full control of orgs and teams)
     - ✅ `workflow` (Update GitHub Action workflows)

3. Нажмите **Generate token**
4. **СКОПИРУЙТЕ ТОКЕН** (он больше не появится!)

### Шаг 2: Настройте токен

```bash
cd /Users/user/Documents/Projects/Github/baltset-ai-workspace

# Откройте файл и вставьте ваш токен
nano .env.github
# Замените YOUR_TOKEN_HERE на ваш токен, сохраните (Ctrl+O, Enter, Ctrl+X)

# Загрузите токен в окружение
source .env.github
```

### Шаг 3: Создайте все репозитории

```bash
bash setup/create-repos-api.sh
```

**Ожидаемый результат:**
```
🚀 Создание репозиториев для организации baltset-org

📦 Создание репозитория: SharedWorkspace
   ✅ Создан: https://github.com/baltset-org/SharedWorkspace

📦 Создание репозитория: electric-service-platform
   ✅ Создан: https://github.com/baltset-org/electric-service-platform

... (ещё 9 репозиториев)

✅ Процесс завершён!
```

### Шаг 4: Клонируйте SharedWorkspace

```bash
cd ~/Documents/Projects/Github
git clone git@github.com:baltset-org/SharedWorkspace.git
cd SharedWorkspace
```

### Шаг 5: Скопируйте конфигурацию workspace

```bash
# Копируем все файлы
cp -r /Users/user/Documents/Projects/Github/baltset-ai-workspace/* .
cp /Users/user/Documents/Projects/Github/baltset-ai-workspace/.cursorrules .
cp /Users/user/Documents/Projects/Github/baltset-ai-workspace/.env.github .

# Используем BALTSET-специфичный README
rm README.md
mv README-BALTSET.md README.md

# Коммитим
git add .
git commit -m "Initial BALTSET workspace setup with AI configuration"
git push origin main
```

### Шаг 6: Клонируйте остальные репозитории

```bash
# Загрузите токен (если ещё не загружен)
source .env.github

# Клонируйте все репозитории
bash setup/clone-baltset-repos.sh
```

**Структура после клонирования:**
```
SharedWorkspace/
├── Dev/
│   ├── electric-service-platform/
│   ├── baltset-website/
│   ├── client-portal/
│   ├── executor-app/
│   ├── admin-dashboard/
│   ├── analytics-service/
│   ├── ai-integration/
│   ├── notification-service/
│   ├── payment-gateway/
│   └── shared-components/
├── Projects/
├── Docs/
├── .cursorrules
└── README.md
```

### Шаг 7: Перенесите существующий код

```bash
# Перенос electro39.ru в репозиторий
cd Dev/electric-service-platform
cp -r /Users/user/Documents/Projects/Github/balt-set.ru/electric-service-automation-main/* .

git add .
git commit -m "Import existing electric service platform (electro39.ru)"
git push origin main
```

### Шаг 8: Откройте в Cursor

```bash
cd ~/Documents/Projects/Github/SharedWorkspace
cursor .
```

---

## 🧪 Тестирование AI в Cursor

После открытия workspace, протестируйте AI с контекстом:

### Тест 1: Загрузка контекста
```
Используй контекст стратегии
```

**Ожидаемый ответ:** AI должен подтвердить, что загружен контекст БАЛТСЕТЬ

### Тест 2: Анализ рынка
```
Проанализируй рынок электроуслуг в Калининграде.
Какие основные конкуренты? Какие ниши не заняты?
```

**Ожидаемый ответ:** AI должен использовать данные из `Docs/strategy/` для анализа

### Тест 3: Генерация кода
```
Создай новую React компоненту для отображения списка заявок
с фильтрацией по статусу и дате
```

**Ожидаемый ответ:** AI должен сгенерировать код с использованием стилей и паттернов из существующего кода

---

## 📁 Структура репозиториев

### 1. **SharedWorkspace** (главный)
- Конфигурация AI (`.cursorrules`)
- Документация стратегии
- Скрипты автоматизации
- Общая документация

### 2. **electric-service-platform**
- Основная платформа electro39.ru
- Frontend (React + TypeScript)
- Backend (Python FastAPI)
- База данных (PostgreSQL)

### 3. **baltset-website**
- Корпоративный сайт baltset.ru
- Лендинги
- SEO контент
- Блог

### 4. **client-portal**
- Личный кабинет клиента
- История заявок
- Оплата онлайн
- Уведомления

### 5. **executor-app**
- Мобильное приложение для мастеров
- Навигация
- Чат с клиентами
- Отчёты о работе

### 6. **admin-dashboard**
- Административная панель
- Управление заявками
- Аналитика
- Настройки системы

### 7. **analytics-service**
- Сбор метрик
- Дашборды
- Отчёты
- Интеграция с Yandex.Metrica

### 8. **ai-integration**
- Claude API интеграция
- Автоматизация обработки заявок
- Чат-бот
- Генерация смет

### 9. **notification-service**
- Email (Yandex SMTP)
- SMS
- Push-уведомления
- Telegram bot

### 10. **payment-gateway**
- ЮКасса
- Сбербанк
- Тинькофф
- Обработка платежей

### 11. **shared-components**
- UI библиотека
- React компоненты
- Стили (Tailwind CSS)
- Иконки

---

## 🛠️ Полезные команды

### Обновить все репозитории
```bash
cd ~/Documents/Projects/Github/SharedWorkspace
bash setup/update-all.sh
```

### Создать новый репозиторий
```bash
source .env.github
curl -X POST \
  -H "Authorization: token $GITHUB_TOKEN" \
  -H "Accept: application/vnd.github.v3+json" \
  "https://api.github.com/orgs/baltset-org/repos" \
  -d '{"name":"new-repo","description":"Description","private":false,"auto_init":true}'
```

### Проверить статус всех репозиториев
```bash
cd ~/Documents/Projects/Github/SharedWorkspace/Dev
for dir in */; do
  echo "=== $dir ==="
  cd "$dir"
  git status -s
  cd ..
done
```

---

## ❓ Troubleshooting

### Ошибка: "Permission denied (publickey)"
```bash
# Проверьте SSH ключи
ssh -T git@github.com

# Если ошибка, добавьте ключ:
ssh-add ~/.ssh/id_ed25519
# или
ssh-add ~/.ssh/id_rsa
```

### Ошибка: "Repository not found"
Проверьте:
1. Репозиторий создан: https://github.com/baltset-org
2. У вас есть доступ к организации
3. Используется правильное имя репозитория

### Ошибка: "Bad credentials" при создании репозиториев
```bash
# Проверьте токен
echo $GITHUB_TOKEN

# Если пусто, загрузите снова:
source .env.github
```

---

## 📚 Дополнительные ресурсы

- [GitHub Organizations](https://docs.github.com/en/organizations)
- [GitHub API](https://docs.github.com/en/rest)
- [Cursor AI](https://cursor.sh/docs)
- [FastAPI](https://fastapi.tiangolo.com/)
- [React](https://react.dev/)

---

## 🎯 Roadmap

### Фаза 1: Настройка (Сегодня) ✅
- [x] Создать организацию
- [ ] Создать все репозитории
- [ ] Настроить workspace
- [ ] Перенести существующий код

### Фаза 2: CI/CD (Завтра)
- [ ] Настроить GitHub Actions
- [ ] Автоматический деплой
- [ ] Тесты
- [ ] Линтеры

### Фаза 3: AI интеграция (Эта неделя)
- [ ] Claude API
- [ ] Автообработка заявок
- [ ] Чат-бот
- [ ] Генерация смет

### Фаза 4: Расширение (След. неделя)
- [ ] Мобильное приложение
- [ ] Аналитика
- [ ] Платежи
- [ ] Масштабирование

---

Готово! Теперь у вас есть полноценный AI-first workspace для БАЛТСЕТЬ! 🚀
