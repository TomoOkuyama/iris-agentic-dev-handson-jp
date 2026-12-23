FROM containers.intersystems.com/intersystems/iris-community:2026.3

COPY --chown=irisowner:irisowner iris/ /opt/handson/iris/
COPY --chown=irisowner:irisowner demo/ /opt/handson/demo/

# 1. 日本語ロケール（jpuw）を入れる。ロケールの変更は再起動後に有効になるので、ここで一度止める
RUN iris start IRIS quietly \
 && iris session IRIS -U %SYS < /opt/handson/iris/locale.script \
 && iris stop IRIS quietly

# 2. 各回のサンプル（demo/NN-*/）を番号順に読み込む
RUN bash /opt/handson/iris/load-demo.sh
