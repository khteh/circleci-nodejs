FROM node:26
LABEL org.opencontainers.image.authors="Kok How, Teh <funcoolgeeek@gmail.com>"
ARG DEBIAN_FRONTEND=noninteractive
RUN apt update -y --fix-missing
RUN apt upgrade -y
RUN apt install -y --no-install-recommends tzdata gnupg2 gnupg libimage-exiftool-perl redis-server sudo apt-transport-https git-lfs awscli libgtk-4-1 libgbm-dev libnotify-dev libnss3 libxss1 libasound2 libxtst6 xauth xvfb  openssh-client git postgresql
RUN SUDO_FORCE_REMOVE=yes apt purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false '*-dev'
RUN rm -rf /var/lib/apt/lists/*
RUN rm -f /etc/localtime
RUN ln -s /usr/share/zoneinfo/Asia/Singapore /etc/localtime
RUN echo "Asia/Singapore" | tee /etc/timezone
RUN dpkg-reconfigure --frontend noninteractive tzdata
ENV DOCKER_CLIENT_VER=29.10.2
RUN curl -sL -o /tmp/docker-$DOCKER_CLIENT_VER.tgz https://download.docker.com/linux/static/stable/x86_64/docker-$DOCKER_CLIENT_VER.tgz
RUN tar zxf /tmp/docker-$DOCKER_CLIENT_VER.tgz -C /tmp
RUN mv /tmp/docker/* /usr/bin
RUN curl -sLO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
RUN install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl
#ENTRYPOINT ["run.sh"]
CMD ["bash"]
