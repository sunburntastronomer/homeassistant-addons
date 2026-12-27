# Homedocs 4 (https://github.com/wendevlin/homedocs) with navigation.patch applied.
# app.tar.gz is made by build-app.sh, so nothing is compiled on the Home Assistant machine.
FROM oven/bun:1.4.2-alpine
WORKDIR /app
ENV NODE_ENV=production \
    DOCS_ROOT=/config \
    LEGACY_DOCS_ROOT=/homeassistant/homedocs \
    DATA_DIR=/data \
    PORT=8099 \
    SHARE_PORT=8098 \
    WEB_DIR=/app/web \
    SAMPLE_DOCS_DIR=/app/sample-docs
ADD app.tar.gz /app/

CMD ["bun", "server/index.js"]
