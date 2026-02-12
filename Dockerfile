#stage 1->build stage
#use the node image as build
FROM node:22-alpine AS build

#Sets working directory inside teh container /app
WORKDIR /app

#copy json files to use docker layer caching
COPY package*.json ./

#install dependencies- npm ci it preferred in producton
RUN npm ci

#copy entire project to ./app
COPY . .

#runs build script
RUN npm run build

#stage2->Production stage
#use ngnix image as a webserver
FROM nginx:latest

#copy from the first stage 
COPY --from=build /app/dist /usr/share/nginx/html 

