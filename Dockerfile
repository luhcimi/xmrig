FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    cmake \
    libuv1-dev \
    libssl-dev \
    libhwloc-dev \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /src

COPY . .

RUN cmake -S . -B build \
    -DCMAKE_BUILD_TYPE=Release \
    -DWITH_HWLOC=ON \
    -DWITH_OPENCL=OFF \
    -DWITH_CUDA=OFF \
    && cmake --build build --parallel 2 \
    && install -m 755 build/xmrig /usr/local/bin/xmrig

ENTRYPOINT ["/usr/local/bin/xmrig"]
