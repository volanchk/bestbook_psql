#!/bin/bash

# Ожидание готовности базы данных
echo "Waiting for PostgreSQL..."

while ! nc -z pgdb 5432; do
  sleep 0.1
done

echo "PostgreSQL started"

# Выполнение миграций
python manage.py migrate --noinput

# Создание суперпользователя (опционально)
# echo "from django.contrib.auth import get_user_model; User = get_user_model(); User.objects.create_superuser('admin', 'admin@example.com', 'admin') if not User.objects.filter(username='admin').exists() else None" | python manage.py shell

# Запуск сервера
exec "$@"