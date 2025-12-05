FROM ubuntu:22.04

ENV DEBIAN_FRONTEND=noninteractive

# -------------------------------------------------------
# Install dependencies
# -------------------------------------------------------
RUN apt-get update && apt-get install -y \
    wget \
    gnupg \
    xvfb \
    x11vnc \
    fluxbox \
    x11-utils \
    novnc \
    websockify \
    python3 \
    python3-pip \
    net-tools \
    curl \
    unzip \
    --no-install-recommends && \
    rm -rf /var/lib/apt/lists/*

# -------------------------------------------------------
# Install Google Chrome
# -------------------------------------------------------
RUN wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb && \
    apt-get update && \
    apt-get install -y ./google-chrome-stable_current_amd64.deb || true && \
    apt --fix-broken install -y && \
    rm google-chrome-stable_current_amd64.deb

# -------------------------------------------------------
# Install noVNC
# -------------------------------------------------------
RUN mkdir -p /opt/novnc && \
    wget https://github.com/novnc/noVNC/archive/refs/tags/v1.4.0.zip -O /tmp/novnc.zip && \
    unzip /tmp/novnc.zip -d /opt/ && \
    mv /opt/noVNC-1.4.0/* /opt/novnc && \
    rm -rf /tmp/novnc.zip

# -------------------------------------------------------
# Copy startup script
# -------------------------------------------------------
COPY server-start.sh /app/server-start.sh
RUN chmod +x /app/server-start.sh

EXPOSE 8080

CMD ["/app/server-start.sh"]
