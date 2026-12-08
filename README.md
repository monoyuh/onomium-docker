# onomium-docker

Dockerfile for a reproducible OnomiumROM (LineageOS 18.1) build environment.

```sh
docker build -t onomium-build .
docker run --rm -it -v "$PWD/android:/home/builder/android" onomium-build
```
