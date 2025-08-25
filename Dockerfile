FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt update && apt install -y \
    curl \
    unzip \
    tar \
    gcc \
    g++ \
    wget \
    vim \
    make \
    bzip2 \
    patch \
    libedit-dev \
    libjansson-dev \
    libsqlite3-dev \
    libxml2-dev \
    libxslt1-dev \
    libncurses5-dev \
    libssl-dev \
    uuid-dev \
    unixodbc-dev \
    libspeex-dev \
    libspeexdsp-dev \
    libresample1-dev \
    libcurl4-openssl-dev \
    libvorbis-dev \
    libogg-dev \
    libsrtp2-dev \
    libical-dev \
    libiksemel-dev \
    libneon27-dev \
    libgmime-3.0-dev \
    libunbound-dev \
    && apt clean \
    && rm -rf /var/lib/apt/lists/*

RUN wget https://downloads.asterisk.org/pub/telephony/asterisk/asterisk-22-current.tar.gz -O /usr/local/src/asterisk.tar.gz \
  && cd /usr/local/src/ && tar -xvf /usr/local/src/asterisk.tar.gz && rm /usr/local/src/asterisk.tar.gz \
    && mv asterisk* asterisk

WORKDIR /usr/local/src/asterisk

RUN ./configure
RUN make
RUN make install
RUN make samples

RUN touch /var/log/asterisk/messages.log

CMD ["bash", "-c", "asterisk && tail -f /var/log/asterisk/messages.log"]
