FROM mongo:7.0
LABEL maintainer="Alumno 2º DAW" \
      version="1.0.0" \
      description="Base de datos MongoDB inicializada para Vintod"
COPY *.json init.sh /docker-entrypoint-initdb.d/
RUN openssl rand -base64 756 > /etc/mongo-keyfile \
    && chmod 400 /etc/mongo-keyfile \
    && chown mongodb:mongodb /etc/mongo-keyfile
