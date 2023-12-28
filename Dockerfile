FROM node:18-alpine

WORKDIR /usr/src/app

COPY ./app/package*.json ./
RUN npm install

COPY ./app .
RUN npm run build

# Install http-server
RUN npm install -g http-server

EXPOSE 3000

# Serve the content of the dist directory on port 3000
CMD ["http-server", "dist", "-p 3000"]
