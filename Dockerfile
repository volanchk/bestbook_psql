FROM python:3.13-slim

# Установка системных зависимостей для Matplotlib и других пакетов
RUN apt-get update && apt-get install -y \
    netcat-traditional \
    libpq-dev \
    gcc \
    # Зависимости для Matplotlib
    libfreetype6-dev \
    libpng-dev \
    libjpeg-dev \
    # Для работы с графиками
    tk-dev \
    python3-tk \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir /app
WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE 1
ENV PYTHONUNBUFFERED 1
RUN pip install --upgrade pip

COPY requirements.txt /app/
RUN pip install --no-cache-dir -r requirements.txt

COPY . /app/

# Копирование и настройка entrypoint
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 8000

ENTRYPOINT ["/entrypoint.sh"]
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]