#FROM node:16-alpine
FROM node:18-alpine

WORKDIR /usr/src/app

COPY ./app/package*.json ./
RUN npm install
COPY ./app .

RUN npm run build

EXPOSE 3000

CMD ["npx", "serve", "dist"]
#CMD ["npm", "start"]

