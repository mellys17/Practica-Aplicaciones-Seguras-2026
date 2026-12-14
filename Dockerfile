
FROM python:3.12-slim

WORKDIR /app

# Actualizar paquetes vulnerables de Debian
RUN apt-get update \
    && apt-get install -y --no-install-recommends --only-upgrade \
       libc6 \
       libc-bin \
       openssl \
       libssl3t64 \
       libzstd1 \
    && dpkg-query -W libc6 libc-bin openssl libssl3t64 libzstd1 \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir --only-binary=:all: -r requirements.txt

COPY app/ ./app/

RUN useradd --system --uid 10001 --create-home app
USER app

EXPOSE 8000

CMD ["python", "app/main.py"]

