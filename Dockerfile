# Imagen base de Python
FROM python:3.11-slim

# Evitar prompts interactivos
ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

# Carpeta de la app
WORKDIR /app

# Instalar dependencias del sistema (lxml/crypto suelen necesitar)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential libxml2 libxmlsec1 libxmlsec1-openssl ca-certificates \
 && rm -rf /var/lib/apt/lists/*

# Dep. Python
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar código
COPY . .

# Puerto de la app
ENV PORT=8080
ENV PASSWORD="INoboa1234"
EXPOSE 8080

# Comando de arranque
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8080"]
