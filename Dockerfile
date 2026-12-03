# Stage 1: build the static site
FROM node:22-alpine AS build
WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci

COPY . .
ARG PUBLIC_AGENT_API_URL=https://ai.nafis-app.com/api/chat
ENV PUBLIC_AGENT_API_URL=$PUBLIC_AGENT_API_URL
ENV ASTRO_TELEMETRY_DISABLED=1
RUN npm run build

# Stage 2: serve the built files with nginx
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 80
