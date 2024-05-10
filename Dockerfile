FROM node:16-alpine

WORKDIR /usr/src/app

COPY ./app/package*.json ./
RUN yarn install
COPY ./app .

EXPOSE 3000
CMD ["yarn", "start"]
