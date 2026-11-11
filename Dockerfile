FROM python:3.13-slim-trixie

COPY --from=ghcr.io/astral-sh/uv:0.9.5 /uv /uvx /bin/
# The installer requires curl (and certificates) to download the release archive
RUN apt-get update && apt-get install -y --no-install-recommends curl ca-certificates

# Download the latest installer
# ADD https://astral.sh/uv/install.sh /uv-installer.sh

# Run the installer then remove it
# RUN sh /uv-installer.sh && rm /uv-installer.sh

# Ensure the installed binary is on the `PATH`
# ENV PATH="/root/.local/bin/:$PATH"

ADD . /app
WORKDIR /app
RUN uv sync

EXPOSE 8888

ENTRYPOINT uv run fastapi dev main.py --port 8888 --host 0.0.0.0
