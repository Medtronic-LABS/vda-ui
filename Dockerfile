# VDA admin portal (vda-ui): built inside the image, so the committed dist/ folder is not needed for deployment.
# Stage 1: build the static site with TypeScript and Vite
FROM node:20-alpine AS builder
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .

# Build-time settings, passed by the deploy step (--build-arg). No credentials are kept in this file.
ARG VITE_API_BASE_URL=https://vda-api.mdtlabs.org/api/v1
ARG VITE_DEV_AUTH_TOKEN=
ENV VITE_API_BASE_URL=$VITE_API_BASE_URL
ENV VITE_DEV_AUTH_TOKEN=$VITE_DEV_AUTH_TOKEN

RUN npm run build

# Stage 2: serve the static files with nginx (SPA routing, gzip, /healthz for the deploy check)
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
