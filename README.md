# iris-agentic-dev 入門 連載サンプル

InterSystems 開発者コミュニティに投稿している連載「iris-agentic-dev 入門」のサンプルです。記事と同じ IRIS 環境を `docker compose` で作って、手元で試せます。

記事の本文は開発者コミュニティでご覧ください。まずは[第 1 回「AI に IRIS を「見せる」── iris-agentic-dev 入門」](https://jp.community.intersystems.com/node/591709)からどうぞ。

連載の回が公開されるたびに、`demo/` の下にその回のフォルダを追加していきます。

## 連載の一覧

| 回 | 記事（開発者コミュニティ） | サンプル |
|---|---|---|
| 1 | [AI に IRIS を「見せる」── iris-agentic-dev 入門](https://jp.community.intersystems.com/node/591709) | [demo/01-introduction](demo/01-introduction/) |
| 2 | [日本語で頼んで使いこなす ── 主要ツールと Skills](https://jp.community.intersystems.com/node/591719) | [demo/02-tools-and-skills](demo/02-tools-and-skills/) |
| 3 | [安心して AI に任せる ── ガードレール、trust、サービスアカウント](https://jp.community.intersystems.com/node/591728) | [demo/03-safety](demo/03-safety/) |

## 環境

- InterSystems IRIS 2026.3 Community Edition（日本語ロケール jpuw）
- iris-agentic-dev 1.8.0

## IRIS を起動する

Docker と Docker Compose（`docker compose` コマンド）が必要です。

```bash
git clone https://github.com/TomoOkuyama/iris-agentic-dev-handson-jp.git
cd iris-agentic-dev-handson-jp
cp .env.example .env
# .env を開いて IRIS_PASSWORD を自分のパスワードに書き換える
docker compose up -d --build
```

初回はイメージのビルドに 1〜2 分かかります。起動すると、次の状態になっています。

- 日本語ロケール（jpuw）が入っている
- `USER` ネームスペースに、公開済みの全回のサンプルクラスとデータが読み込まれている
- 組み込みユーザー（`_SYSTEM` など）のパスワードが、`.env` の `IRIS_PASSWORD` になっている

管理ポータルは http://localhost:52773/csp/sys/UtilHome.csp です（ポートは `.env` の `IRIS_WEB_PORT` で変えられます）。

iris-agentic-dev からは、次の値で接続します。

| 項目 | 値 |
|---|---|
| ホスト | `localhost` |
| Web ポート | `52773`（`IRIS_WEB_PORT` の値） |
| ユーザー | `_SYSTEM` |
| パスワード | `.env` の `IRIS_PASSWORD` |
| ネームスペース | `USER` |

## 最初の状態に戻す

AI にコードを直してもらったあとなどに、サンプルを最初の状態に戻したいときは、コンテナを作り直します。データはコンテナの中にだけあるので、作り直すと元に戻ります。

```bash
docker compose down
docker compose up -d
```

新しい回のサンプルを取り込むときは、`git pull` のあとにイメージを作り直します。

```bash
git pull
docker compose up -d --build
```

## 止める、消す

```bash
docker compose down              # コンテナを消す（イメージは残る）
docker compose down --rmi local  # イメージも消す
```

## フォルダ構成

```
.
├── docker-compose.yml
├── .env.example          # .env にコピーして使う
├── iris/                 # IRIS イメージの作り方（全回で共通）
│   ├── Dockerfile
│   ├── locale.script     # 日本語ロケールを入れる
│   └── load-demo.sh      # demo/ の下の各回を番号順に読み込む
└── demo/
    ├── 01-introduction/  # 第 1 回
    │   ├── README.md     # この回で試すこと
    │   ├── src/          # USER ネームスペースに読み込むクラス
    │   └── setup.script  # データの投入など（USER ネームスペースで実行）
    ├── 02-tools-and-skills/  # 第 2 回（顧客・受注のデータと、小さなプロダクション）
    └── 03-safety/            # 第 3 回（削除を試す一時データ、設定ファイルの例、サービスアカウント）
```

各回のフォルダには、`src/`（クラス）と `setup.script`（データの投入など）を必要に応じて置きます。イメージを作るときに、`demo/` の下の番号付きフォルダを番号順に読み込みます。
