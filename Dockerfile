FROM ubuntu:latest

RUN apt update && apt install wget findutils libreoffice -y

WORKDIR /phrack

ADD render.sh /phrack/render.sh

RUN chmod +x /phrack/render.sh

ENTRYPOINT [ "bash", "-c", "cd /phrack && ./render.sh" ]
