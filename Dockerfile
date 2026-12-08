# Reproducible LineageOS 18.1 / OnomiumROM build environment.
# Ubuntu 20.04 ships the ncurses5 libs AOSP expects (dodges the Debian 13 breaks).
FROM ubuntu:20.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends \
    bc bison build-essential ccache curl flex g++-multilib gcc-multilib git gnupg \
    gperf imagemagick lib32ncurses5-dev lib32readline-dev lib32z1-dev libelf-dev \
    liblz4-tool libncurses5 libncurses5-dev libsdl1.2-dev libssl-dev libxml2 \
    libxml2-utils lzop pngcrush rsync schedtool squashfs-tools xsltproc zip \
    zlib1g-dev python3 openjdk-8-jdk repo
RUN useradd -m -s /bin/bash builder
USER builder
WORKDIR /home/builder
