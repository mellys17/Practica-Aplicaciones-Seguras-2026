

FROM python:3.12-slim

WORKDIR /app

# Actualizar paquetes del sistema operativo
RUN apt-get update \
    && apt-get install -y --no-install-recommends --only-upgrade \
       passwd \
       login \
    && dpkg-query -W passwd login \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir --only-binary=:all: -r requirements.txt

COPY app/ ./app/

RUN useradd --system --uid 10001 --create-home app

USER app

EXPOSE 8000

CMD ["python", "app/main.py"]


