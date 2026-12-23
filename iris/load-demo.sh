#!/bin/bash
# demo/ の下にある各回のフォルダ（01-introduction など）を番号順に処理する。
#   src/          があれば、その下のクラスを USER ネームスペースに読み込んでコンパイルする
#   setup.script  があれば、USER ネームスペースで実行する（データの投入など）
set -euo pipefail

iris start IRIS quietly

for dir in /opt/handson/demo/[0-9]*/; do
  dir=${dir%/}
  echo "=== ${dir##*/} ==="
  if [ -d "$dir/src" ]; then
    # コンパイルエラーはわざと残しているクラスがあるので、ここでは止めない
    iris session IRIS -U USER <<EOF
Do \$System.OBJ.LoadDir("$dir/src","ck-d",,1)
Halt
EOF
  fi
  if [ -f "$dir/setup.script" ]; then
    iris session IRIS -U USER < "$dir/setup.script"
  fi
done

iris stop IRIS quietly
