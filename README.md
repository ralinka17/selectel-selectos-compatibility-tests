# Тестирование совместимости ПО с SELECTOS (Задание 3 стажировки QA Selectel)

## Выбранное ПО
- PostgreSQL (версии 14–16)
- Docker (версия 24+)

Это ключевые компоненты для серверных проектов на базе Debian (SELECTOS).

## Что запросил бы у заказчика
- Точная версия SELECTOS + ISO/репозиторий
- Архитектура сервера (x86_64 / arm64?)
- Доступ по SSH (root/sudo)
- Целевые версии ПО
- Критерии успеха (установка, запуск, базовые операции, отсутствие ошибок в логах)
- Ограничения (SELinux, firewall, запрещённые репозитории)

## Чек-лист тестирования

### PostgreSQL
- Установка из репозитория Debian
- Установка из официального PostgreSQL Apt
- Запуск службы (systemctl)
- Проверка статуса и pg_isready
- Создание пользователя и базы
- Подключение локально и по TCP
- Базовые операции (CREATE TABLE, INSERT, SELECT)
- Перезапуск/остановка
- Проверка логов

### Docker
- Установка из официального репозитория
- Запуск демона
- docker info / --version
- Pull hello-world
- Запуск контейнера
- docker ps / images
- Тест с портом и volume (nginx)
- Проверка логов

### Общие
- Нет конфликтов пакетов
- Нет ошибок в SELinux/AppArmor (если включены)
- Базовая работа под нагрузкой

## Реализованные автотесты
- `postgresql-test.sh` — установка, запуск, создание базы, подключение, простая таблица
- `docker-test.sh` — установка, запуск, hello-world, nginx с портом

## Как запустить локально (на VM с SELECTOS)

1. Создать виртуальную машину с SELECTOS (VirtualBox / VMware / KVM)
2. Установить ОС
3. Склонироватьы репозиторий:
   ```bash
   git clone https://github.com/ralinka17/selectel-selectos-compatibility-tests.git
   cd selectel-selectos-compatibility-tests/tests