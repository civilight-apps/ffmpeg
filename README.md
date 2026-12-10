# FFmpeg

Chimera Linux 公式イメージをベースにした FFmpeg CLI コンテナです。GitHub Actions が `main` への push ごとに変換テストを実行し、成功した `linux/amd64` イメージを `ghcr.io/civilight-apps/ffmpeg:latest` と `ghcr.io/civilight-apps/ffmpeg:sha-<コミットSHA>` に配信します。

## AppRuntime

`~/.config/apps.yaml` の `apps` に追加します。`$HOME/Videos` をコンテナの作業ディレクトリ `/work` にマウントするため、相対パスで指定したファイルはホストの `$HOME/Videos` に対応します。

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
app-runtime ffmpeg -i input.mp4 output.webm
```

コマンド名を `ffmpeg` にしたい場合は、`app-runtime` と同じディレクトリに `ffmpeg` というシンボリックリンクを作成します。

## GHCR の公開設定

GHCR の初回配信時、パッケージは既定で非公開になります。AppRuntime から認証なしで取得できるようにするには、初回配信後にパッケージ管理者が [Package settings](https://github.com/orgs/civilight-apps/packages/container/ffmpeg/settings) の **Change visibility** で **Public** を選びます。
