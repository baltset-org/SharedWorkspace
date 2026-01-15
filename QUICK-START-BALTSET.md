# БАЛТСЕТЬ - Quick Start Guide

## 🎯 Цель

Этот guide поможет вам за 1 час настроить полноценный AI-first workspace для БАЛТСЕТЬ.

---

## ⏱️ Временная шкала

- **10 минут:** Создание GitHub организации и репозиториев
- **15 минут:** Настройка локального workspace
- **15 минут:** Первое знакомство с AI context switching
- **20 минут:** Миграция первых документов

**Итого: ~60 минут до полностью рабочего workspace**

---

## 📋 Предварительные требования

### Установленное ПО:
- ✅ **Git** (проверьте: `git --version`)
- ✅ **Cursor Editor** (скачайте с https://cursor.sh)
- ✅ **GitHub Account** (зарегистрируйтесь на github.com)
- ✅ **SSH Keys** (настройте для GitHub)

### Проверка SSH:
```bash
# Проверьте наличие SSH ключа
ls -la ~/.ssh

# Если ключа нет, создайте:
ssh-keygen -t ed25519 -C "your_email@baltset.ru"

# Добавьте ключ в GitHub:
cat ~/.ssh/id_ed25519.pub
# Скопируйте и добавьте на: https://github.com/settings/keys
```

---

## 🚀 Шаг 1: Создание GitHub организации (10 минут)

### 1.1 Создайте организацию

1. Перейдите на: https://github.com/organizations/new
2. Введите название: `baltset-org` (или любое другое)
3. Email: ваш корпоративный email
4. План: **Free** (для начала достаточно)

### 1.2 Создайте репозитории

Выполните эти команды в терминале (замените `baltset-org` на название вашей организации):

```bash
# Установите GitHub CLI (если еще не установлен)
# Mac:
brew install gh

# Windows (через Chocolatey):
choco install gh

# Или скачайте с: https://cli.github.com

# Авторизуйтесь
gh auth login

# Создайте все необходимые репозитории
gh repo create baltset-org/SharedWorkspace --private
gh repo create baltset-org/Strategy --private
gh repo create baltset-org/Product --private
gh repo create baltset-org/Operations --private
gh repo create baltset-org/Marketing --private
gh repo create baltset-org/Finance --private
gh repo create baltset-org/Dev-ElectricalService --private
gh repo create baltset-org/Dev-TelegramBots --private
gh repo create baltset-org/Dev-AIplatform --private
gh repo create baltset-org/Projects-Clients --private
gh repo create baltset-org/Projects-Internal --private
```

**Альтернатива (через веб-интерфейс):**
1. Зайдите на https://github.com/orgs/baltset-org/repositories/new
2. Создайте каждый репозиторий вручную (поставьте галочку **Private**)

---

## 🛠️ Шаг 2: Настройка локального workspace (15 минут)

### 2.1 Клонируйте главный репозиторий

```bash
# Перейдите в вашу рабочую директорию
cd ~/Documents/Projects

# Клонируйте SharedWorkspace
git clone git@github.com:baltset-org/SharedWorkspace.git
cd SharedWorkspace

# Скопируйте файлы из шаблона
cp -r /Users/user/Documents/Projects/Github/baltset-ai-workspace/* .
cp -r /Users/user/Documents/Projects/Github/baltset-ai-workspace/.cursorrules .

# Удалите файлы шаблона (оставьте только БАЛТСЕТЬ версии)
rm README.md
mv README-BALTSET.md README.md

# Закоммитьте изменения
git add .
git commit -m "Initial setup: Add BALTSET AI workspace configuration"
git push origin main
```

### 2.2 Создайте setup скрипт

Создайте файл `setup/clone-baltset-repos.sh`:

```bash
#!/bin/bash

# БАЛТСЕТЬ Repository Setup Script
# This script clones all department repositories into the workspace

echo "🚀 Setting up БАЛТСЕТЬ AI Workspace..."
echo ""

ORG_NAME="baltset-org"  # Замените на вашу организацию
BASE_DIR=$(pwd)

# Department Repos
echo "📁 Cloning department repositories..."

mkdir -p Docs
cd Docs

repos=(
  "Strategy"
  "Product"
  "Operations"
  "Marketing"
  "Finance"
)

for repo in "${repos[@]}"; do
  if [ -d "$repo" ]; then
    echo "  ⏭️  $repo already exists, skipping..."
  else
    echo "  📥 Cloning $repo..."
    git clone "git@github.com:$ORG_NAME/$repo.git"
  fi
done

cd "$BASE_DIR"

# Dev Repos
echo ""
echo "💻 Cloning development repositories..."

mkdir -p Dev
cd Dev

dev_repos=(
  "Dev-ElectricalService"
  "Dev-TelegramBots"
  "Dev-AIplatform"
)

for repo in "${dev_repos[@]}"; do
  repo_name="${repo#Dev-}"  # Remove 'Dev-' prefix for folder name
  if [ -d "$repo_name" ]; then
    echo "  ⏭️  $repo_name already exists, skipping..."
  else
    echo "  📥 Cloning $repo..."
    git clone "git@github.com:$ORG_NAME/$repo.git" "$repo_name"
  fi
done

cd "$BASE_DIR"

# Project Repos
echo ""
echo "📋 Cloning project repositories..."

mkdir -p Projects
cd Projects

project_repos=(
  "Projects-Clients"
  "Projects-Internal"
)

for repo in "${project_repos[@]}"; do
  repo_name="${repo#Projects-}"  # Remove 'Projects-' prefix
  if [ -d "$repo_name" ]; then
    echo "  ⏭️  $repo_name already exists, skipping..."
  else
    echo "  📥 Cloning $repo..."
    git clone "git@github.com:$ORG_NAME/$repo.git" "$repo_name"
  fi
done

cd "$BASE_DIR"

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "  1. Open this workspace in Cursor"
echo "  2. Try: 'Используй контекст стратегии'"
echo "  3. Read: README.md for more information"
echo ""
```

Сделайте скрипт исполняемым:
```bash
chmod +x setup/clone-baltset-repos.sh
```

### 2.3 Запустите setup

```bash
# Выполните setup
bash setup/clone-baltset-repos.sh

# Проверьте структуру
tree -L 2
```

Вы должны увидеть:
```
SharedWorkspace/
├── Docs/
│   ├── Strategy/
│   ├── Product/
│   ├── Operations/
│   ├── Marketing/
│   └── Finance/
├── Dev/
│   ├── ElectricalService/
│   ├── TelegramBots/
│   └── AIplatform/
└── Projects/
    ├── Clients/
    └── Internal/
```

---

## 🤖 Шаг 3: Первое знакомство с AI (15 минут)

### 3.1 Откройте workspace в Cursor

```bash
# Из директории SharedWorkspace
cursor .
```

### 3.2 Протестируйте AI context switching

Откройте Cursor Chat (⌘/Ctrl + L) и попробуйте:

**Тест 1: Стратегический контекст**
```
Используй контекст стратегии

Проанализируй рынок электроуслуг в Санкт-Петербурге.
Кто наши основные конкуренты и в чем наше преимущество?
```

**Тест 2: Продуктовый контекст**
```
Используй контекст продукта

Какие технологии мы используем в нашем веб-приложении?
Создай краткий tech stack overview.
```

**Тест 3: Операционный контекст**
```
Используй контекст операций

Опиши процесс обработки заявки от клиента.
Создай пошаговую инструкцию.
```

**Тест 4: Маркетинговый контекст**
```
Используй контекст маркетинга

Какие маркетинговые каналы мы должны использовать
для привлечения клиентов в СПб?
```

**Тест 5: Технический контекст**
```
Используй контекст разработки

Покажи пример React компонента для отображения услуги
с ценой в нашем приложении. Используй TypeScript и Tailwind.
```

### 3.3 Проверка работы

Если AI корректно отвечает с пониманием контекста БАЛТСЕТЬ - все работает! ✅

---

## 📝 Шаг 4: Миграция первых документов (20 минут)

### 4.1 Создайте структуру в Strategy

```bash
cd Docs/Strategy

mkdir -p Competitors Business-Model Growth-Plan

# Создайте первый документ
cat > Competitors/README.md << 'EOF'
# Анализ конкурентов БАЛТСЕТЬ

## Типы конкурентов

### 1. Местные электрики
- Частные мастера
- Небольшие компании
- Объявления на Avito

### 2. Крупные компании
- Федеральные сети
- Местные крупные игроки
- Сервисные платформы

### 3. Онлайн-платформы
- Агрегаторы услуг
- Маркетплейсы
- Booking платформы

## Наши преимущества

1. **Прозрачное ценообразование** - онлайн-калькулятор
2. **Быстрая обработка** - автоматизация через боты
3. **Качество** - проверенные электрики
4. **Технологичность** - современное веб-приложение

## TODO: Детальный анализ

- [ ] Собрать информацию по каждому конкуренту
- [ ] Проанализировать цены
- [ ] Изучить маркетинговые стратегии
- [ ] Определить наши уникальные преимущества
EOF

git add .
git commit -m "docs: Add competitors analysis structure"
git push
```

### 4.2 Создайте документ по продукту

```bash
cd ../Product

mkdir -p Roadmap Features User-Research

cat > Roadmap/README.md << 'EOF'
# Product Roadmap - БАЛТСЕТЬ

## Q1 2026

### Завершено ✅
- Основное веб-приложение (electric-service-automation)
- Калькулятор стоимости с кабелем
- Интеграция Yandex Forms
- Система скидок и промокодов

### В работе 🔄
- Онлайн-бронирование времени
- Личный кабинет клиента
- История заказов
- Push-уведомления

### Запланировано 📋
- Мобильное приложение (iOS/Android)
- Расширенная аналитика для клиентов
- Интеграция с платежными системами
- API для партнеров

## Q2 2026

### Приоритеты
1. Завершить личный кабинет
2. Запустить мобильное приложение
3. Интегрировать онлайн-оплату
4. Добавить систему отзывов

## Q3-Q4 2026

### Стратегические цели
- Масштабирование на другие города
- B2B продукт для управляющих компаний
- AI-ассистент для клиентов
- Predictive maintenance система
EOF

git add .
git commit -m "docs: Add product roadmap for 2026"
git push
```

### 4.3 Создайте операционные процессы

```bash
cd ../Operations

mkdir -p Processes Metrics Quality

cat > Processes/order-workflow.md << 'EOF'
# Процесс обработки заявки

## 1. Получение заявки

**Источники:**
- Веб-форма на baltset.ru
- Yandex Forms
- Telegram боты
- Звонок (редко)

**Действия:**
1. Заявка попадает в Supabase (таблица `orders`)
2. Автоматическое уведомление менеджеру
3. Telegram уведомление электрикам (если срочная)

## 2. Обработка заявки

**Ответственный:** Менеджер / Автоматическая система

**Шаги:**
1. Проверка корректности данных
2. Оценка сложности работ
3. Назначение электрика
4. Подтверждение времени с клиентом

**SLA:** 15 минут для обычных, 5 минут для срочных

## 3. Выполнение работ

**Ответственный:** Электрик

**Шаги:**
1. Подтверждение прибытия
2. Осмотр и уточнение объема
3. Согласование с клиентом
4. Выполнение работ
5. Приемка работ клиентом

**SLA:** В согласованное время ±15 минут

## 4. Завершение и оплата

**Шаги:**
1. Финальная сумма (может отличаться от предварительной)
2. Оплата (наличные/карта/онлайн)
3. Закрытие заявки в системе
4. Запрос обратной связи

## 5. Post-sale

**Шаги:**
1. Автоматический запрос отзыва (через 1 день)
2. Follow-up звонок (через 1 неделю)
3. Предложение дополнительных услуг
4. Добавление в базу постоянных клиентов

## Метрики процесса

- Время от заявки до ответа: **< 15 мин**
- Время от заявки до выполнения: **< 4 часа** (срочные), **< 24 часа** (обычные)
- Конверсия заявка→заказ: **> 70%**
- Выполнение SLA: **> 90%**
- NPS: **> 50**
EOF

git add .
git commit -m "docs: Add order processing workflow"
git push
```

---

## ✅ Проверка успешной настройки

### Checklist:

- [ ] ✅ GitHub организация создана
- [ ] ✅ Все репозитории созданы
- [ ] ✅ Локальный workspace настроен
- [ ] ✅ Cursor открывает workspace
- [ ] ✅ AI context switching работает
- [ ] ✅ Первые документы мигрированы
- [ ] ✅ Git push/pull работает

### Тест финальной проверки:

Откройте Cursor и спросите:

```
Проанализируй нашу текущую структуру workspace.
Что уже настроено, и что нужно сделать дальше?
```

Если AI дает осмысленный ответ с пониманием структуры БАЛТСЕТЬ - **вы успешно настроили AI-first workspace!** 🎉

---

## 🎯 Следующие шаги

### Сегодня:
1. Поделитесь доступом с командой
2. Проведите 15-минутный воркшоп
3. Попросите каждого добавить один документ

### На этой неделе:
1. Мигрируйте все существующие документы
2. Создайте структуру для всех департаментов
3. Настройте ежедневный sync (update-all.sh)
4. Обучите команду AI context switching

### В этом месяце:
1. Полная миграция на AI workspace
2. Первые автоматизации (отчеты, аналитика)
3. Интеграция с Supabase
4. Настройка CI/CD для документации

---

## 🆘 Troubleshooting

### Проблема: SSH ключ не работает
```bash
# Проверьте SSH connection
ssh -T git@github.com

# Должно вывести: "Hi USERNAME! You've successfully authenticated..."

# Если не работает, добавьте ключ в SSH agent:
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519
```

### Проблема: git clone падает с ошибкой 403
```bash
# Убедитесь что вы используете SSH, а не HTTPS:
# ✅ Правильно: git@github.com:baltset-org/repo.git
# ❌ Неправильно: https://github.com/baltset-org/repo.git
```

### Проблема: AI не понимает контекст
```bash
# Проверьте что .cursorrules загружен:
cat .cursorrules

# Если файл пустой, скопируйте из шаблона:
cp /Users/user/Documents/Projects/Github/baltset-ai-workspace/.cursorrules .
```

### Проблема: Репозиторий не найден
```bash
# Проверьте имя организации:
gh repo list baltset-org

# Убедитесь что вы в команде организации:
# https://github.com/orgs/baltset-org/people
```

---

## 📞 Помощь

**Техподдержка:**
- GitHub Issues: https://github.com/baltset-org/SharedWorkspace/issues
- Email: tech@baltset.ru

**Документация:**
- README.md - Полная документация
- BALTSET-IMPLEMENTATION-PLAN.md - Детальный план
- .cursorrules - AI конфигурация

**Оригинальный шаблон:**
- https://github.com/vsevolodustinov/ai-first-workspace-template

---

**Поздравляем! Вы настроили AI-first организацию! 🚀🤖**

Теперь ваша команда работает с AI, который понимает весь контекст бизнеса БАЛТСЕТЬ.

**Welcome to the future!** ✨

