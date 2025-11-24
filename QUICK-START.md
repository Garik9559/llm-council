# ⚡ Быстрый старт LLM Council на Mac с OrbStack

## Копируй и вставляй команды по порядку:

### 1️⃣ Установи OrbStack
```bash
brew install orbstack
open -a OrbStack
```

### 2️⃣ Клонируй репозиторий
```bash
git clone https://github.com/Garik9559/llm-council.git
cd llm-council
```

### 3️⃣ Переключись на ветку с Docker
```bash
git checkout claude/project-overview-015ng3i8o1jKX65o3xNZNUQJ
```

### 4️⃣ Настрой API ключ
```bash
cp .env.example .env
nano .env
```

Добавь свой ключ:
```
OPENROUTER_API_KEY=sk-or-v1-твой-ключ
```

Получи ключ здесь: https://openrouter.ai/

### 5️⃣ Запусти
```bash
chmod +x start-docker.sh
./start-docker.sh
```

### 6️⃣ Открой браузер
```
http://localhost:5173
```

## Готово! 🎉

---

## Полезные команды

```bash
# Остановить
docker-compose down

# Посмотреть логи
docker-compose logs -f

# Пересобрать
docker-compose up --build

# Проверить статус
docker ps
```

---

**Проблемы?** Читай полную инструкцию: [DOCKER-QUICKSTART.md](DOCKER-QUICKSTART.md)
