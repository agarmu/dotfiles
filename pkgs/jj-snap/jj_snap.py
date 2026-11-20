import json
import os
import subprocess
import sys


def jj(*args):
    return subprocess.run(
        ["jj", *args],
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
    ).returncode


def main():
    try:
        cwd = json.load(sys.stdin).get("cwd")
    except (ValueError, AttributeError):
        cwd = None
    try:
        os.chdir(cwd or ".")
    except OSError:
        return 0
    if jj("--ignore-working-copy", "root") == 0:
        jj("util", "snapshot")
    return 0


if __name__ == "__main__":
    sys.exit(main())
