# 🐳 Полная инструкция по развертыванию LLM Council на Mac

## Шаг 1: Установите OrbStack

OrbStack - это быстрая и легковесная альтернатива Docker Desktop для Mac.

```bash
brew install orbstack
```

Или скачайте с: https://orbstack.dev/

После установки запустите OrbStack из Applications или командой:
```bash
open -a OrbStack
```

**Проверьте установку:**
```bash
docker --version
docker-compose --version
```

> **Примечание:** Если у вас уже установлен Docker Desktop, можете использовать его вместо OrbStack.

---

## Шаг 2: Клонируйте репозиторий

```bash
# Клонируйте репозиторий
git clone https://github.com/Garik9559/llm-council.git

# Перейдите в директорию проекта
cd llm-council
```

---

## Шаг 3: Переключитесь на нужную ветку (если требуется)

Если вы хотите использовать версию с Docker из конкретной ветки:

```bash
# Посмотрите доступные ветки
git branch -a

# Переключитесь на ветку с Docker поддержкой
git checkout claude/project-overview-015ng3i8o1jKX65o3xNZNUQJ

# Или просто используйте main ветку (если изменения уже смержены)
git checkout main
```

**Убедитесь, что у вас есть Docker файлы:**
```bash
ls -la | grep -E "(Dockerfile|docker-compose)"
```

Вы должны увидеть:
- `Dockerfile.backend`
- `Dockerfile.frontend`
- `docker-compose.yml`

---

## Шаг 4: Настройте API ключ OpenRouter

### 4.1. Получите API ключ

1. Зайдите на https://openrouter.ai/
2. Зарегистрируйтесь или войдите
3. Перейдите в раздел "Keys"
4. Создайте новый API ключ
5. Пополните баланс (минимум $5-10 для начала)

### 4.2. Создайте .env файл

```bash
# Скопируйте пример
cp .env.example .env

# Откройте файл в редакторе
nano .env
# или
code .env
# или
open -e .env
```

**Добавьте ваш ключ:**
```bash
OPENROUTER_API_KEY=sk-or-v1-ваш-настоящий-ключ-здесь
```

Сохраните и закройте файл.

**Проверьте, что ключ добавлен:**
```bash
cat .env
```

---

## Шаг 5: Запустите проект

### Вариант A: Простой запуск (рекомендуется для начала)

```bash
# Дайте права на выполнение скрипту
chmod +x start-docker.sh

# Запустите
./start-docker.sh
```

### Вариант B: С помощью Makefile

```bash
# Запуск в режиме разработки (с hot reload)
make docker

# Или в production режиме (оптимизированный)
make docker-prod
```

### Вариант C: Напрямую через docker-compose

```bash
# Development режим (с hot reload)
docker-compose up

# Или в фоне
docker-compose up -d

# Production режим
docker-compose -f docker-compose.prod.yml up -d
```

---

## Шаг 6: Откройте в браузере

**Development режим:**
```
http://localhost:5173
```

**Production режим:**
```
http://localhost
```

---

## 🎉 Готово!

Вы должны увидеть интерфейс LLM Council. Задайте вопрос и посмотрите, как модели работают в совете!

---

## 📊 Проверка статуса

```bash
# Посмотрите запущенные контейнеры
docker ps

# Вы должны увидеть:
# - llm-council-backend (порт 8001)
# - llm-council-frontend (порт 5173)

# Посмотрите логи
docker-compose logs -f

# Логи конкретного сервиса
docker-compose logs backend
docker-compose logs frontend
```

---

## 🛠 Полезные команды

### Управление контейнерами

```bash
# Остановить
docker-compose down
# или
make stop

# Перезапустить
docker-compose restart

# Пересобрать после изменений кода
docker-compose up --build
# или
make rebuild

# Полная очистка (удалить контейнеры и volumes)
docker-compose down -v
# или
make clean
```

### Просмотр логов

```bash
# Все логи
docker-compose logs -f

# Только backend
docker-compose logs -f backend

# Только frontend
docker-compose logs -f frontend

# Последние 100 строк
docker-compose logs --tail=100
```

### Войти в контейнер

```bash
# Backend
docker exec -it llm-council-backend sh

# Frontend
docker exec -it llm-council-frontend sh
```

---

## 🐛 Troubleshooting

### Проблема: "Port is already allocated"

```bash
# Найдите процесс, использующий порт
lsof -i :8001
lsof -i :5173

# Убейте процесс или измените порт в docker-compose.yml
```

### Проблема: "Cannot connect to backend"

```bash
# Проверьте, что backend запущен
docker ps | grep backend

# Проверьте логи backend
docker-compose logs backend

# Убедитесь, что .env файл корректный
cat .env

# Перезапустите backend
docker-compose restart backend
```

### Проблема: "Permission denied" при создании data/

```bash
# Создайте директорию вручную
mkdir -p data/conversations
chmod -R 755 data/
```

### Проблема: "API key invalid"

- Проверьте, что ключ скопирован полностью
- Убедитесь, что на счету есть деньги (https://openrouter.ai/)
- Проверьте, что нет лишних пробелов в .env файле
- Перезапустите контейнеры: `docker-compose restart`

### Проблема: OrbStack не запускается

```bash
# Убедитесь, что OrbStack запущен
open -a OrbStack

# Или используйте Docker Desktop
brew install --cask docker
```

### Проблема: "No such file: docker-compose.yml"

Вы не в правильной директории или не переключились на нужную ветку:

```bash
# Проверьте, где вы находитесь
pwd

# Должны быть в директории llm-council
cd /path/to/llm-council

# Проверьте ветку
git branch

# Переключитесь на ветку с Docker
git checkout claude/project-overview-015ng3i8o1jKX65o3xNZNUQJ
```

---

## 🔄 Обновление кода

Если код обновился в репозитории:

```bash
# Остановите контейнеры
docker-compose down

# Получите последние изменения
git pull origin main
# или для конкретной ветки
git pull origin claude/project-overview-015ng3i8o1jKX65o3xNZNUQJ

# Пересоберите и запустите
docker-compose up --build
```

---

## 🎯 Режимы работы

### Development (разработка)
- Файл: `docker-compose.yml`
- Hot reload включен
- Frontend: порт 5173
- Исходники монтируются как volumes
- Команда: `make docker` или `docker-compose up`

### Production (продакшн)
- Файл: `docker-compose.prod.yml`
- Оптимизированные образы
- Frontend: порт 80 (через Nginx)
- Статические файлы
- Команда: `make docker-prod` или `docker-compose -f docker-compose.prod.yml up -d`

---

## 📚 Дополнительная документация

- **Подробная документация:** [README.docker.md](README.docker.md)
- **Основная документация:** [README.md](README.md)
- **Технические заметки:** [CLAUDE.md](CLAUDE.md)

---

## ✅ Чеклист быстрого старта

- [ ] OrbStack установлен и запущен
- [ ] Репозиторий склонирован
- [ ] Переключились на нужную ветку (если требуется)
- [ ] Файл .env создан и содержит OPENROUTER_API_KEY
- [ ] Баланс OpenRouter пополнен
- [ ] docker-compose.yml существует в директории проекта
- [ ] Запустили `docker-compose up` или `./start-docker.sh`
- [ ] Открыли http://localhost:5173 в браузере
- [ ] Задали тестовый вопрос и получили ответы

---

**Вопросы или проблемы?** Проверьте логи: `docker-compose logs -f`
