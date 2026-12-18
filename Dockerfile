FROM python:3.14-slim

ENV PYTHONDONTWRITEDBYTECODE=1
ENV PYTHONNUNBUFFERED=1

WORKDIR /app

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN addgroup --system app && adduser --system --ingroup app app

USER app

CMD [ "gunicorn", "config.wsgi:application", "--bind", "0.0.0.0:8000" ]