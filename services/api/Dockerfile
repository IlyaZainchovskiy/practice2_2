# Stage 1: install dependencies
FROM node:18-alpine AS deps
WORKDIR /usr/src/app
COPY package*.json ./
RUN npm ci

# Stage 2: build application if build script exists
FROM node:18-alpine AS builder
WORKDIR /usr/src/app
COPY --from=deps /usr/src/app/node_modules ./node_modules
COPY . .
RUN npm run build --if-present

# Stage 3: production runtime
FROM node:18-alpine AS runtime
WORKDIR /usr/src/app
COPY --from=builder /usr/src/app .

RUN addgroup -S app && adduser -S app -G app
RUN chown -R app:app /usr/src/app
RUN chmod +x /usr/src/app/docker-entrypoint.sh

ENV NODE_ENV=production
USER app

ENTRYPOINT ["/usr/src/app/docker-entrypoint.sh"]
CMD ["npm", "start"]
