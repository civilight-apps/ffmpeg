FROM docker.io/chimeralinux/chimera:latest

LABEL org.opencontainers.image.source="https://github.com/civilight-apps/ffmpeg"
LABEL org.opencontainers.image.description="FFmpeg CLI on Chimera Linux"

RUN apk add --no-cache ca-certificates ffmpeg

WORKDIR /work
ENTRYPOINT ["/usr/sbin/ffmpeg"]
