FROM node:18-alpine3.20

WORKDIR /usr/src/app

COPY . .

# Cria a pasta node_modules dentro da imagem
RUN npm install

# Cria a pasta dist dentro da imagem
RUN npm run build

EXPOSE 3333

CMD ["npm", "start"]