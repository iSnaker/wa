# Webasyst Docker Development Environment

Готовая среда разработки для фреймворка [Webasyst](https://www.webasyst.ru/) на базе Docker.

## 🚀 Что включено

- **PHP 7.4** с Apache
- **MySQL 8.0** — база данных
- **phpMyAdmin** — веб-интерфейс для управления БД
- **Webasyst Framework** — последняя версия из официального репозитория

### Установленные PHP-расширения

- mbstring, curl, gd, zip, gettext
- mysqli, pdo, pdo_mysql
- opcache, imagick

## 📋 Требования

- [Docker](https://www.docker.com/get-started)
- [Docker Compose](https://docs.docker.com/compose/install/)

## 🔧 Установка и запуск

1. Клонируйте или скачайте этот репозиторий
2. Перейдите в директорию проекта
3. Запустите контейнеры:

```bash
docker-compose up -d
```

При первом запуске Docker автоматически:
- Соберет образ сервера (если используется локальный Dockerfile)
- Скачает необходимые образы
- Создаст volumes для данных
- Клонирует Webasyst Framework

## 🌐 Доступ к сервисам

После запуска доступны следующие сервисы:

| Сервис | URL | Описание |
|--------|-----|----------|
| **Webasyst** | http://localhost:8888 | Основное приложение |
| **phpMyAdmin** | http://localhost:8080 | Управление базой данных |
| **MySQL** | localhost:3306 | Прямое подключение к БД |

### Данные для подключения к MySQL

- **Host:** `mysql` (внутри Docker) или `localhost` (с хоста)
- **Port:** `3306`
- **User:** `root`
- **Password:** `root`
- **Database:** `wa`

## 📁 Структура проекта

```
.
├── docker-compose.yml    # Конфигурация Docker Compose
├── Dockerfile           # Сборка образа сервера
└── README.md           # Этот файл
```

## 💾 Volumes

Данные сохраняются в именованных volumes:

- `data` — файлы Webasyst (/var/www/html)
- `mysql` — база данных MySQL

## 🛠 Полезные команды

### Остановить контейнеры
```bash
docker-compose down
```

### Перезапустить
```bash
docker-compose restart
```

### Просмотр логов
```bash
docker-compose logs -f
```

### Просмотр логов конкретного сервиса
```bash
docker-compose logs -f server
docker-compose logs -f mysql
```

### Доступ к консоли контейнера
```bash
docker-compose exec server bash
```

### Пересобрать образ
```bash
docker-compose build --no-cache server
docker-compose up -d
```

## 📝 Настройки PHP

В образе настроены следующие параметры для разработки:

- `memory_limit` = 512M
- `upload_max_filesize` = 64M
- `post_max_size` = 64M
- `max_execution_time` = 120
- `display_errors` = On
- `error_reporting` = E_ALL

## 🔒 Безопасность

⚠️ **Внимание!** Эта конфигурация предназначена **только для разработки**.

Не используйте её в продакшене без дополнительных настроек безопасности:
- Смените пароли MySQL
- Отключите phpMyAdmin
- Настройте правильные права доступа
- Отключите отображение ошибок PHP

## 🆘 Решение проблем

### Порты заняты
Если порты 8888, 8080 или 3306 уже используются, измените их в `docker-compose.yml`:

```yaml
ports:
  - "другой_порт:80"
```

### Проблемы с правами доступа
На Linux/Mac может потребоваться настроить права:

```bash
docker-compose exec server chown -R www-data:www-data /var/www/html
```

### Очистка и переустановка

Для полной очистки (удалит все данные!):

```bash
docker-compose down -v
docker-compose up -d
```

## 📚 Документация

- [Webasyst Framework](https://github.com/webasyst/webasyst-framework)
- [Официальная документация Webasyst](https://www.webasyst.ru/developers/)
- [Docker Documentation](https://docs.docker.com/)

## 📄 Лицензия

Проект распространяется "как есть" для целей разработки.

---

**Приятной разработки! 🎉**
