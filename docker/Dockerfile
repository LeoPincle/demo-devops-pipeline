FROM python:3.11-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Seguridad: crear usuario no root
RUN useradd -m -u 10001 appuser

WORKDIR /app

# Instalar dependencias del sistema mínimas
RUN apt-get update \
    && apt-get install -y --no-install-recommends curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Copiar y instalar requirements
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar código
COPY app/ /app/

# Exponer puerto
EXPOSE 5000

USER appuser

# Servir con gunicorn (2 workers + 1 thread c/u)
CMD ["gunicorn", "-w", "2", "-b", "0.0.0.0:5000", "app:app", "--threads", "1"]
