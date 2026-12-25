# 第 3 回：安心して使うための仕組み

記事: [開発者コミュニティ（第 3 回）](https://jp.community.intersystems.com/node/591728)

第 1 回・第 2 回のサンプルに、次のものを足します。

| ファイル | 内容 |
|---|---|
| `setup.script` | 削除を試すための一時データ `^DemoWork`（3 件）を作ります。イメージを作るときに自動で実行されます |
| `operator-readonly.toml` | AI を「読むだけ」にする設定の例。自分のホームディレクトリに `~/.iris-agentic-dev.toml` として置きます |
| `repo-example/.iris-agentic-dev.toml` | リポジトリに置かれた設定ファイルの例（削除を許可しようとする）。`iris-agentic-dev trust` で信頼するまで無視されます |
| `service-account.script` | AI が実行するコード用のサービスアカウント `iad_agent` を作ります（下の手順で手動実行） |

## サービスアカウントを作る

パスワードは自分で決めて、環境変数 `AGENT_PASSWORD` で渡します。リポジトリのフォルダで実行します。

```bash
docker compose exec -T -e AGENT_PASSWORD=<決めたパスワード> iris iris session IRIS -U %SYS < demo/03-safety/service-account.script
```

## repo-example を試した後は

`trust` で信頼したファイルは、次のコマンドで取り消せます。

```bash
iris-agentic-dev trust --list
iris-agentic-dev trust --revoke <ファイルのパス>
```

環境の作り方はリポジトリの README を見てください。
