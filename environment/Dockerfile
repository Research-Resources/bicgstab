# hash:sha256:f7e9b9c945f940f68a85b7a6ed717d1f28462f6f3ec5748338c1291af699d1df
FROM registry.codeocean.com/codeocean/ubuntu:20.04-cuda11.7.0-cudnn8

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        gcc=4:9.3.0-1ubuntu2 \
        nvidia-cuda-toolkit=10.1.243-3 \
    && rm -rf /var/lib/apt/lists/*
