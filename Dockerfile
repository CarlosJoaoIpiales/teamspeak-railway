FROM debian:bullseye-slim

ENV TS3SERVER_LICENSE=accept
WORKDIR /teamspeak

RUN apt-get update && \
    apt-get install -y wget bzip2 ca-certificates && \
    wget https://files.teamspeak-services.com/releases/server/3.13.7/teamspeak3-server_linux_amd64-3.13.7.tar.bz2 && \
    tar xjf teamspeak3-server_linux_amd64-3.13.7.tar.bz2 && \
    mv teamspeak3-server_linux_amd64/* . && \
    rm -rf teamspeak3-server_linux_amd64*

EXPOSE 10011 30033

CMD ["./ts3server_minimal_runscript.sh"]
