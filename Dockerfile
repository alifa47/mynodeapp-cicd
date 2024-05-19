FROM node:16-alpine

WORKDIR /usr/src/app

COPY ./app/package*.json ./
RUN yarn install
COPY ./app .
#test

EXPOSE 3000
CMD ["yarn", "start"]
