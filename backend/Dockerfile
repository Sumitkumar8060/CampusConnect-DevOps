FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
# used for Ignores peer dependency conflicts during dependency resolution --legacy-peer-deps
COPY . .
ENV NODE_ENV=production
EXPOSE 3000
CMD ["npm","start"]