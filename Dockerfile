# Stage 1: Get apk from alpine
FROM alpine:latest AS alpine

# Stage 2: Build the custom n8n image
FROM n8nio/n8n:latest

# Copy apk and its dependencies from Alpine stage
COPY --from=alpine /sbin/apk /sbin/apk
COPY --from=alpine /usr/lib/libapk.so* /usr/lib/

# Switch to root user to install ffmpeg
USER root

# Install ffmpeg using apk and clean up
RUN apk update && apk add --no-cache ffmpeg && rm -rf /var/cache/apk/*

# Switch back to the non-root 'node' user for security
USER node