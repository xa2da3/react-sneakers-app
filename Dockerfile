# Use a minimal base image for reduced attack surface
FROM ubuntu:20.04

# Set non-interactive frontend to avoid prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install required tools
RUN apt-get update && \
    apt-get install -y curl && \
    apt-get remove -y nodejs npm && \
    # Install Node.js 18 (LTS) from nodesource
    curl -fsSL https://deb.nodesource.com/setup_20.x | bash - && \
    apt-get install -y \
    nodejs \
    git \
    python3 \
    python3-pip \
    htop && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Verify Node.js and npm versions
RUN node --version && npm --version

# Create a working directory
WORKDIR /app

# Create a non-root user for running the container
RUN useradd -m -s /bin/bash sandboxuser && \
    chown -R sandboxuser:sandboxuser /app

# Configure npm cache for sandboxuser
RUN mkdir /tmp/npm-cache && \
    chown sandboxuser:sandboxuser /tmp/npm-cache && \
    npm config set cache /tmp/npm-cache --global

# Switch to non-root user
USER sandboxuser

# RUN git clone https://github.com/xa2da3/react-sneakers-app.git /app/repos/

# WORKDIR /app/repos/react-sneakers-app

# RUN git clone https://github.com/xa2da3/react-sneakers-app.git .

# RUN npm i

# Set default command to an interactive shell
CMD ["/bin/bash"]
