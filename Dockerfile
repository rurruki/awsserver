# Використовуємо легкий офіційний образ Node.js
FROM node:18-alpine

# Створюємо робочу директорію в контейнері
WORKDIR /app

# Копіюємо package.json та встановлюємо залежності
COPY package*.json ./
RUN npm install

# Копіюємо всі інші файли проєкту
COPY . .

# Відкриваємо порт 3000
EXPOSE 3000

# Запускаємо сервер
CMD ["node", "server.js"]