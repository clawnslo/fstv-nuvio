FROM node:18-alpine
WORKDIR /app
ENV PUPPETEER_SKIP_DOWNLOAD=true
ENV PORT=7777
COPY package*.json ./
RUN npm install --production
COPY . .
EXPOSE 7777
CMD ["npm", "start"]
