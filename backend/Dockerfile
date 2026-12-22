

# Stage 1: Production Dependencies

FROM node:22-alpine AS dependencies

WORKDIR /app

COPY package.json package-lock.json ./

RUN npm ci --omit=dev && npm cache clean --force



# Stage 2: Production Runtime

FROM node:22-alpine AS runtime

ENV NODE_ENV=production
ENV PORT=5000

WORKDIR /app


COPY --from=dependencies --chown=node:node /app/node_modules ./node_modules


COPY --chown=node:node . .

USER node

EXPOSE 5000

CMD ["node", "server.js"]
