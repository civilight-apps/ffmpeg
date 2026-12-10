# FFmpeg on Chimera Linux

Run FFmpeg and FFprobe in a container based on the official Chimera Linux image. The image is available for `linux/amd64` at `ghcr.io/civilight-apps/ffmpeg:latest`. To pin a build, use its `sha-<full-commit-sha>` tag instead of `latest`.

## Run with Docker

The GHCR package currently requires read access. Sign in and pull it before running the examples:

```sh
docker login ghcr.io --username YOUR_GITHUB_USERNAME
docker pull ghcr.io/civilight-apps/ffmpeg:latest
```

When prompted for a password, use a GitHub personal access token (classic) with the `read:packages` scope. If you use AppRuntime, pull the image into the same Rootless Docker daemon that AppRuntime uses.

From a directory containing `input.mp4`, run:

```sh
docker run --rm --volume "$PWD:/work" ghcr.io/civilight-apps/ffmpeg:latest \
  -i input.mp4 -c:v libx264 -c:a aac output.mp4
```

The image runs `ffmpeg` by default and uses `/work` as its working directory. The bind mount makes `input.mp4` available to the container and keeps `output.mp4` in your current directory.

To inspect the output with FFprobe:

```sh
docker run --rm --volume "$PWD:/work:ro" --entrypoint /usr/sbin/ffprobe \
  ghcr.io/civilight-apps/ffmpeg:latest -v error -show_format output.mp4
```

## Run with AppRuntime

With [AppRuntime](https://github.com/civilight-apps/runtime) and Rootless Docker installed, add the `ffmpeg` entry under `apps` in `~/.config/apps.yaml` (or `$XDG_CONFIG_HOME/apps.yaml` if set):

```yaml
apps:
  ffmpeg:
    image: ghcr.io/civilight-apps/ffmpeg:latest
    mounts:
      - source: $HOME/Videos
        target: /work
```

```sh
app-runtime ffmpeg -version
app-runtime ffmpeg -i input.mp4 -c:v libx264 -c:a aac output.mp4
```

With this configuration, both files are in `$HOME/Videos`. To run it as `ffmpeg` directly, create a symlink named `ffmpeg` next to the `app-runtime` executable in a directory on your `PATH`.
