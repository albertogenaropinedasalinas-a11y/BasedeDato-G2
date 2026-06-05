#Documentacion de contenedores Doker de sistemas gestores de base de datos

![ImagennDoker](./img/imagen_doker.png)


## Cotenedor del tutorial de docker
docker pull docker/getting-started

docker pull postgres:14.22-trixie 

docker pull mcr.microsoft.com/mssql/server:2022-latest

docker run -d -p 80:80 docker/getting-started

- -d detech(El proceso del contenido se ejecuta en background)

-p (port, publish) (Mapea el puerto)
-docker/getting-started (Nombre de la imagen)

## Contenedor del DBMS MariaDB
doker pull mariadb:lts-ubi9

##comandos doker
| Comando | Descripcion |
| :--- | :--- |
| doker pull nombre_imagen | **Decarga una imagen de DokerHub** [Doker Hub](https://hub.doker.com)|
| Doker image | **Visualizar las imagenes que se encuentran en doker**|



