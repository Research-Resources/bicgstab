# hash:sha256:0ae8eff4d0e24fc81337904566a0cc1c839baf729ebf92e46dd639a929ed46eb
FROM registry.codeocean.com/codeocean/ubuntu:20.04-cuda11.7.0-cudnn8

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        gcc \
        nvidia-cuda-toolkit=10.1.243-3 \
    && rm -rf /var/lib/apt/lists/*
