# Imagen de la app del taller. La versión y el color se fijan al construir:
#   docker build -t taller-app:v1 --build-arg VERSION=v1 --build-arg COLOR=#2563eb .
#   docker build -t taller-app:v2 --build-arg VERSION=v2 --build-arg COLOR=#16a34a .
#   docker build -t taller-app:v3 --build-arg VERSION=v3 --build-arg COLOR=#dc2626 --build-arg BROKEN=true .
FROM nginx:1.27-alpine

ARG VERSION=v1
ARG COLOR=#2563eb
ARG BROKEN=false

COPY index.html /usr/share/nginx/html/index.html
COPY nginx.conf /etc/nginx/conf.d/default.conf

RUN sed -i "s/__VERSION__/${VERSION}/g; s/__COLOR__/${COLOR}/g" /usr/share/nginx/html/index.html \
 && echo "${VERSION}" > /usr/share/nginx/html/version \
 && if [ "${BROKEN}" = "true" ]; then \
      echo "version defectuosa: sin /healthz"; \
    else \
      echo "ok" > /usr/share/nginx/html/healthz; \
    fi

LABEL app.version="${VERSION}"
EXPOSE 80
