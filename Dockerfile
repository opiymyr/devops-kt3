FROM node:20-alpine
LABEL org.opencontainers.image.source="https://github.com/opiymyr/devops-kt3"
WORKDIR /app
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
EXPOSE 3000
CMD ["node", "src/server.js"]
