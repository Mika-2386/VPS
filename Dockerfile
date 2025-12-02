FROM python:3.11-slim

WORKDIR /app

# Копируем файлы проекта
COPY . /app

# Установка зависимостей
RUN pip install --upgrade pip
RUN pip install -r requirements.txt

# Собираем статику (если используете)
# RUN python manage.py collectstatic --noinput

EXPOSE 8000

CMD ["gunicorn", "VPS.wsgi:application", "--bind", "0.0.0.0:8000"]