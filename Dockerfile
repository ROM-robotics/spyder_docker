FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive
ENV TZ=Asia/Yangon

# ------------------------------------------------------------------------------
# Basic packages + Full XCB & OpenGL dependencies for Qt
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
    # Display & Graphics Libraries
    libgl1-mesa-glx \
    libgl1-mesa-dri \
    libglib2.0-0 \
    libxkbcommon-x11-0 \
    # Full XCB Suite for Spyder/Qt
    libxcb-xinerama0 \
    libxcb-cursor0 \
    libxcb-icccm4 \
    libxcb-image0 \
    libxcb-keysyms1 \
    libxcb-randr0 \
    libxcb-render-util0 \
    libxcb-shape0 \
    libxcb-util1 \
    libxcb-xfixes0 \
    libxcb-xinput0 \
    libxcb1 \
    libx11-xcb1 \
    # Python Packages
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
# Setup Virtual Environment FIRST
# ------------------------------------------------------------------------------
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"

# Upgrade pip inside venv
RUN pip install --upgrade pip

# ------------------------------------------------------------------------------
# Install Spyder & Scientific packages inside venv
# ------------------------------------------------------------------------------
RUN pip install \
    spyder \
    spyder-kernels \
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

# Default command
CMD ["spyder"]