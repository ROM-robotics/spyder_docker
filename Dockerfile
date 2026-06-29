FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Yangon

# ------------------------------------------------------------------------------
# Basic packages
# ------------------------------------------------------------------------------
RUN apt-get update && apt-get install -y \
    software-properties-common \
    wget \
    curl \
    git \
    nano \
    vim \
    build-essential \
    cmake \
    pkg-config \
    unzip \
    zip \
    locales \
    sudo \
    x11-apps \
    libgl1-mesa-glx \
    libglib2.0-0 \
    libxkbcommon-x11-0 \
    libxcb-xinerama0 \
    libxcb-cursor0 \
    python3 \
    python3-dev \
    python3-pip \
    python3-venv \
    python3-setuptools \
    python3-wheel \
    && rm -rf /var/lib/apt/lists/*

# ------------------------------------------------------------------------------
# UTF-8 Locale
# ------------------------------------------------------------------------------
RUN locale-gen en_US.UTF-8
ENV LANG=en_US.UTF-8
ENV LC_ALL=en_US.UTF-8

# ------------------------------------------------------------------------------
# Upgrade pip
# ------------------------------------------------------------------------------
RUN python3 -m pip install --upgrade pip

# ------------------------------------------------------------------------------
# Install Spyder
# ------------------------------------------------------------------------------
RUN pip install \
    spyder \
    spyder-kernels

# ------------------------------------------------------------------------------
# Useful scientific packages
# ------------------------------------------------------------------------------
RUN pip install \
    numpy \
    scipy \
    matplotlib \
    pandas \
    scikit-learn \
    ipython \
    jupyter

# ------------------------------------------------------------------------------
# Create default workspace
# ------------------------------------------------------------------------------
WORKDIR /workspace

# ------------------------------------------------------------------------------
# Create default virtual environment
# ------------------------------------------------------------------------------
RUN python3 -m venv /opt/venv

ENV PATH="/opt/venv/bin:${PATH}"

RUN pip install --upgrade pip

# ------------------------------------------------------------------------------
# Default command
# ------------------------------------------------------------------------------
CMD ["spyder"]