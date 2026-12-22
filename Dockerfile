FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# Install OpenMPI, GCC, Python 3.11, and Qt/VTK X11 + OpenGL dependencies
RUN apt-get update && apt-get install -y \
    software-properties-common \
    wget curl git build-essential \
    openmpi-bin libopenmpi-dev \
    libgl1-mesa-glx libgl1-mesa-dri libegl1 \
    libxkbcommon-x11-0 libxcb-icccm4 libxcb-image0 \
    libxcb-keysyms1 libxcb-randr0 libxcb-render-util0 \
    libxcb-xinerama0 libxcb-xfixes0 libxcb-shape0 \
    libdbus-1-3 libfontconfig1 libxrender1 libxtst6 \
    && add-apt-repository -y ppa:deadsnakes/ppa \
    && apt-get update && apt-get install -y \
    python3.11 python3.11-venv python3.11-dev \
    && rm -rf /var/lib/apt/lists/*

# Ensure python3 points to Python 3.11
RUN update-alternatives --install /usr/bin/python3 python3 /usr/bin/python3.11 1

WORKDIR /workspace

