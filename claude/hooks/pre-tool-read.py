#!/usr/bin/env python3

import json
import sys

INSTRUCTION = """代わりに offset と limit、または rg、head、tail を使ってください。

使い方:
- offset と limit: 狭い範囲を読む
- rg : シンボルやクラスを探す
- sed -n START,ENDp: 狭い範囲を読む
- head -c: 先頭の N バイトを読む
- tail -c: 末尾の N バイトを読む

例:
  rg 'def perform' {file_path}
  head -c 5000 {file_path}
  tail -c 5000 {file_path}"""


def main():
    """allow_large が指定された読み込みを拒否する。"""
    tool_input = json.load(sys.stdin).get("tool_input", {})
    if tool_input.get("allow_large") is not True:
        return 0

    instruction = INSTRUCTION.format(file_path=tool_input.get("file_path", ""))
    print(f"allow_large は禁止されています。{instruction}", file=sys.stderr)
    return 2


try:
    sys.exit(main())
except Exception as error:
    print(f"hookが異常終了したためブロックしました: {error}", file=sys.stderr)
    sys.exit(2)
