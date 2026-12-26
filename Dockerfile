# --- Stage 1: Build the C application. ---
FROM debian:stable-slim AS builder

# Install build dependencies.
RUN apt-get update && apt-get install -y \
    build-essential \
    gcc             \
    make            \
    xxd             \
    libfcgi-dev     \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . .

# Compile the app.
RUN make

# --- Stage 2: Final production image. ---
FROM nginx:stable

# Install runtime dependencies (spawn-fcgi, the fcgi library).
RUN apt-get update && apt-get install -y \
    spawn-fcgi  \
    libfcgi-dev \
    && rm -rf /var/lib/apt/lists/*

# Load compiled C application from the 'builder' stage.
COPY --from=builder /app/build/app /usr/local/bin/app

# Copy custom Nginx configuration.
COPY infra/nginx.conf /etc/nginx/nginx.conf

# Entrypoint. See `infra/entrypoint.sh`.
COPY infra/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# EXPOSE 80 # Needed if not using Docker Compose.

# Set the entrypoint script to run when the container starts.
ENTRYPOINT ["/entrypoint.sh"]