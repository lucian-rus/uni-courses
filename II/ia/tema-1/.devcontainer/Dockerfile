FROM mcr.microsoft.com/devcontainers/python:3.12-bookworm

# Copy uv and uvx binaries directly from the official image
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# (Optional) Set environment variables for uv
ENV UV_LINK_MODE=copy