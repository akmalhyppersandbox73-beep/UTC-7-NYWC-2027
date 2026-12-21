
FROM node:22-alpine

WORKDIR /app

RUN apk add --no-cache unzip

COPY NYWC-2027.zip /tmp/app.zip

RUN unzip -q /tmp/app.zip -d /tmp/x \
    && cp -a /tmp/x/nywc/. /app/ \
    && rm -rf /tmp/x /tmp/app.zip

RUN npm ci --omit=dev

ENV PORT=3000
ENV NODE_ENV=production

EXPOSE 3000

CMD ["node", "server/server.js"]
