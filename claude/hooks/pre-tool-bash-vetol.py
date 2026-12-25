#!/usr/bin/env python3

import json
import os
import subprocess
import sys


def main():
    """vetol のポリシーに違反するコマンドを拒否する。"""
    command = json.load(sys.stdin).get("tool_input", {}).get("command", "")
    config_file = os.environ.get("VETOL_CONFIG_PATH", "")

    if not os.path.isfile(config_file):
        print(f"vetol がセットアップされていません。ユーザーに確認してください: {config_file}", file=sys.stderr)
        return 2

    result = subprocess.run(
        ["vetol", "--config", config_file, command],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.PIPE,
        text=True,
        errors="replace",
    )
    if result.returncode != 0:
        print(
            f"コマンドを実行できません: {command}\n"
            f"{result.stderr.rstrip()}\n"
            "実行できないことをユーザーに通知してください。",
            file=sys.stderr,
        )
        return 2

    return 0


try:
    sys.exit(main())
except Exception as error:
    print(f"hookが異常終了したためブロックしました: {error}", file=sys.stderr)
    sys.exit(2)
