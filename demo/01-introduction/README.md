# 第 1 回 AI に IRIS を「見せる」── iris-agentic-dev 入門

記事: [開発者コミュニティ（第 1 回）](https://jp.community.intersystems.com/node/591709)

受注を扱う小さな `Demo` パッケージです。昔ながらの書き方で `^Order` グローバルを直接読み書きしているクラスが混ざっています。

## クラス

| クラス | 内容 |
|---|---|
| `Demo.Customer` | 顧客（永続クラス） |
| `Demo.PremiumCustomer` | 優良顧客。`Demo.Customer` を継承 |
| `Demo.Order` | 受注（永続クラス）。`^Order` は使わない |
| `Demo.Legacy.OrderUtil` | `^Order` に受注を登録する、金額を返す |
| `Demo.Report.Daily` | `^Order` の金額を合計する |
| `Demo.Batch.Cleanup` | 古い受注を `^Order` から消す夜間バッチ |

`^Order` には 3 件のデータ（1001〜1003）が入っています。

**`Demo.Report.Daily` はわざとコンパイルエラーにしてあります**（右カッコを 1 つ閉じ忘れています）。記事の「コンパイルして、エラーがあれば直して」を試すためです。AI に直してもらったあと元に戻したいときは、コンテナを作り直してください（[README](../../README.md#最初の状態に戻す)）。

## 試してみる

記事で使ったプロンプトです。iris-agentic-dev をつないだ AI アシスタントに頼んでみてください。

1. 接続の確認

   > check_config を呼んで、つながっている IRIS のバージョンとネームスペースを教えて。

2. グローバルの使われ方を調べる

   > ^Order グローバルを使っているクラスを全部探して、それぞれ何をしているか短く教えて。

3. 継承関係を図にする

   > Demo.PremiumCustomer の継承関係を Mermaid のクラス図にして。

4. コンパイルして直す

   > Demo パッケージをコンパイルして、エラーがあれば直してもう一度コンパイルして。

AI の答えは、使うモデルやタイミングによって毎回少しずつ変わります。
