# afp-example-hello

[AlwaysFreePlatform](https://github.com/h-akira/AlwaysFreePlatform)（OCI の Always Free の枠で、小さな Web アプリを動かす基盤）で動かす、いちばん小さなプロジェクトのサンプル。DB に訪問の回数を数えて表示する Python のアプリ。

新しいプロジェクトを作るときは、このリポジトリをコピーして始めるのが早い。約束（`compose.afp.yaml` に書くこと）と使い方は、基盤の wiki の「プロジェクトをデプロイする」にある。

## ファイル

| ファイル | 中身 |
|---|---|
| `app.py` | アプリ。`GET /` が DB に訪問を数えて表示し、`GET /health` が DB につながるかだけを見る |
| `compose.afp.yaml` | 基盤が動かす compose のファイル。値は、デプロイのときに基盤が環境変数で渡す |
| `compose.yaml` | ローカルで動かす compose のファイル（基盤の MySQL に揃えた MySQL のコンテナ付き） |
| `mysql/heatwave.cnf` | 基盤の MySQL HeatWave に振る舞いを揃える設定。基盤のリポジトリの `mysql/heatwave.cnf` のコピー |
| `mysql/init/01-grant.sql` | ローカルの MySQL を初めて起動したときに流す SQL。DB の名前に `_` があっても、アプリのユーザがその DB を使えるように権限を付け直す。コピーしたら名前を変える |
| `build_spec.yaml` | 自動のデプロイ（`release` ブランチへの push）で、OCI DevOps が使うビルドの手順 |
| `Dockerfile`・`requirements.txt` | イメージ |

## ローカルで動かす

```sh
docker compose up --build
# http://localhost:8080/ を開く
```

MySQL のバージョンは、基盤の `mysql/VERSION` に合わせる（`compose.yaml` の `image:`）。

## デプロイする

- 自動のデプロイ：基盤の管理者にこのリポジトリを伝えたうえで、`release` ブランチとバージョンのタグ（`v*`）を一緒に push する。

  ```sh
  git tag v1
  git push --atomic origin HEAD:release v1
  ```

- ローカルから：基盤の管理者が、基盤のコードのディレクトリで `make deploy PROJECT=hello DIR=../hello` を実行する。

`main` への push だけでは、デプロイされない。
