FROM node:lts-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run astro telemetry disable
RUN npm run build

FROM nginx/nginx-unprivileged:alpine AS runtime
COPY ./nginx/astro.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 8080