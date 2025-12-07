# Simple Dockerfile that uses a community Xray image and runs the config
FROM gegedesembri/xray-vless:latest

# Create config dir and copy the config
RUN mkdir -p /etc/xray
COPY config.json /etc/xray/config.json

# Expose the standard http(s) ports (Koyeb will route with its proxy)
EXPOSE 80 443

# Start xray with the provided config
ENTRYPOINT ["/usr/bin/xray", "-config", "/etc/xray/config.json"]
