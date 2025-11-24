# 🐳 Docker Quick Start Guide

## Самый быстрый способ запустить LLM Council на Mac

### 1. Установите Docker Desktop

```bash
brew install --cask docker
```

Или скачайте с https://www.docker.com/products/docker-desktop

### 2. Настройте API ключ

```bash
# Скопируйте пример
cp .env.example .env

# Откройте и добавьте свой ключ
nano .env  # или используйте любой редактор
```

Добавьте:
```
OPENROUTER_API_KEY=sk-or-v1-ваш-ключ-здесь
```

Получите ключ на: https://openrouter.ai/

### 3. Запустите!

**Вариант A: Простой запуск**
```bash
chmod +x start-docker.sh
./start-docker.sh
```

**Вариант B: С Makefile**
```bash
make docker
```

**Вариант C: Напрямую с docker-compose**
```bash
docker-compose up
```

### 4. Откройте браузер

```
http://localhost:5173
```

Готово! 🎉

---

## Полезные команды

```bash
# Остановить
make stop
# или
docker-compose down

# Посмотреть логи
make logs
# или
docker-compose logs -f

# Пересобрать после изменений
make rebuild
# или
docker-compose up --build

# Полная очистка
make clean
```

---

## Production режим

Для production (с Nginx, оптимизированный):

```bash
make docker-prod
```

Откройте: http://localhost (порт 80)

---

## Troubleshooting

**Порт занят?**
```bash
# Измените порт в docker-compose.yml
ports:
  - "8080:8001"  # вместо 8001
```

**Docker не запускается?**
- Убедитесь, что Docker Desktop запущен
- Проверьте: `docker --version`

**Backend не подключается к API?**
- Проверьте `.env` файл
- Убедитесь, что API ключ правильный
- Перезапустите: `docker-compose restart backend`

---

Подробная документация: [README.docker.md](README.docker.md)
