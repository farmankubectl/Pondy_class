FROM ubuntu:latest

LABEL maintainer="Hitech"

RUN apt update && \
    apt install -y nginx && \
    apt clean

COPY * /var/www/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
