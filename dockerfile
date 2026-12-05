#PROCESO DE EMPAQUETADO

#seleccionamos la imagen de como vamos a empaquetar la aplicación
FROM node:26.12.1-alpine3.24

#crear el directorio dentro de la imagen que estamos creando
WORKDIR /app
COPY package*.json ./
RUN npm install
# copiamos el archivo que esta en nuestro host
COPY app.js .

# aqui ejecutamos el comando de la app dentro del contenedor
CMD ["node", "app.js"]

