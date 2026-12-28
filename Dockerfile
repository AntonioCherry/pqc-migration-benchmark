FROM debian:trixie
ENV DEBIAN_FRONTEND=noninteractive

# Build tools, OpenSSL, Python and network tools
RUN apt-get update && apt-get install -y ca-certificates build-essential cmake \
    ninja-build git openssl libssl-dev python3 python3-venv tshark iproute2

# liboqs 0.16.0, built from source
RUN git clone --depth 1 --branch 0.16.0 https://github.com/open-quantum-safe/liboqs /tmp/liboqs \
 && cmake -S /tmp/liboqs -B /tmp/liboqs/build -GNinja -DBUILD_SHARED_LIBS=ON \
 && cmake --build /tmp/liboqs/build \
 && cmake --install /tmp/liboqs/build \
 && ldconfig

# Python environment
RUN python3 -m venv /opt/venv \
 && /opt/venv/bin/pip install cryptography pandas matplotlib \
    git+https://github.com/open-quantum-safe/liboqs-python@0.16.0.2
ENV PATH=/opt/venv/bin:$PATH

WORKDIR /work
