FROM nginx:1.28-alpine
COPY index.html /usr/share/nginx/html/index.html
ARG REV=local
RUN echo "$REV" > /usr/share/nginx/html/version.txt
HEALTHCHECK --interval=3s --timeout=2s --retries=8 CMD wget -qO- http://127.0.0.1/version.txt || exit 1
