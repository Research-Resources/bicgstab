# hash:sha256:3fc05d82ebf64d76ff31f6b03d8df0e8c96505064862d201ae9f94d1b0824c36
FROM registry.codeocean.com/codeocean/ubuntu:20.04-cuda11.7.0-cudnn8

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        nvidia-cuda-toolkit=10.1.243-3 \
    && rm -rf /var/lib/apt/lists/*
