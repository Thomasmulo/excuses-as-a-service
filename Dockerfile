# Première étape : compilation
FROM node:24-alpine AS build

LABEL org.opencontainers.image.source="https://github.com/Thomasmulo/excuses-as-a-service"

WORKDIR /app

COPY package*.json ./

RUN npm ci

COPY . .

RUN npm run build


# Deuxième étape : image de production
FROM node:24-alpine

WORKDIR /app

ENV NODE_ENV=production

COPY package*.json ./

RUN npm ci --omit=dev && npm cache clean --force

COPY --from=build /app/dist ./dist

USER node

EXPOSE 3000

CMD ["node", "dist/main"]
