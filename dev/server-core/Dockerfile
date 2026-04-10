# Monorepo-aware image for dev/server-core.
FROM node:20.19.0-alpine AS deps
WORKDIR /app

COPY package.json package-lock.json ./
COPY dev/server-core/package.json ./dev/server-core/package.json

RUN npm ci --workspace @spot3/server-core

FROM deps AS build
COPY dev/server-core/tsconfig.json ./dev/server-core/tsconfig.json
COPY dev/server-core/src ./dev/server-core/src

RUN npm run build --workspace @spot3/server-core

FROM node:20.19.0-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=3001
ENV HOST=0.0.0.0

COPY package.json package-lock.json ./
COPY dev/server-core/package.json ./dev/server-core/package.json

RUN npm ci --omit=dev --workspace @spot3/server-core

COPY --from=build /app/dev/server-core/dist ./dev/server-core/dist

EXPOSE 3001

HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=5 CMD ["node", "-e", "fetch('http://127.0.0.1:3001/health').then((response)=>process.exit(response.ok ? 0 : 1)).catch(()=>process.exit(1))"]

CMD ["npm", "run", "start", "--workspace", "@spot3/server-core"]
