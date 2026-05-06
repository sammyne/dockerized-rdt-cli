# ---- builder ----
FROM python:3.13-slim-trixie AS builder

RUN sed -i 's|deb.debian.org|mirrors.aliyun.com|g' /etc/apt/sources.list.d/debian.sources \
    && apt-get update && apt-get install -y --no-install-recommends git \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir git+https://github.com/public-clis/rdt-cli.git@v0.4.1

# ---- runtime ----
FROM python:3.13-slim-trixie

COPY --from=builder /usr/local/lib/python3.13/site-packages /usr/local/lib/python3.13/site-packages
COPY --from=builder /usr/local/bin/rdt /usr/local/bin/rdt

ENTRYPOINT ["rdt"]
