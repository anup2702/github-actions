FROM node:22-alpine

WORKDIR /app

# layer caching
COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 3000

CMD ["node", "index"]

# docker build -t api .
# docker run -it --rm -p 5000:3000 api