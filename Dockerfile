FROM node:22-alpine
WORKDIR /app
COPY . .
RUN --mount=type=secret,id=ncenv sh -c 'set -a; [ -f /run/secrets/ncenv ] && . /run/secrets/ncenv; set +a; npm install --omit=dev; npm run build --if-present'
ENV PORT=3000
EXPOSE 3000
CMD ["npm", "start"]







