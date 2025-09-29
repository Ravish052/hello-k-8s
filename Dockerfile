FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
COPY app ./app
RUN npm install
COPY . .
EXPOSE 3000
CMD ["node", "app/app.js"]