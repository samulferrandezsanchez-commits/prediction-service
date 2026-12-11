FROM node:22-bookworm-slim
ENV TZ=Europe/Madrid
WORKDIR /app
COPY package*.json ./
RUN ONNXRUNTIME_NODE_INSTALL=skip npm ci --omit=dev
COPY . .
EXPOSE 3002
CMD ["node", "server.js"]
