#!/usr/bin/env bash
# creates an empty day folder with python + go starters (no solutions).
# usage: scripts/new_day.sh <year> <day>      e.g. scripts/new_day.sh 2026 1
set -euo pipefail

year="${1:?usage: scripts/new_day.sh <year> <day>}"
day="${2:?usage: scripts/new_day.sh <year> <day>}"
dir="$(cd "$(dirname "$0")/.." && pwd)/$year/day$day"

if [ -d "$dir" ]; then
  echo "$dir already exists, leaving it alone"
  exit 1
fi

mkdir -p "$dir/py" "$dir/go/part1" "$dir/go/part2"
touch "$dir/input.txt" "$dir/sample.txt"

cat > "$dir/py/config.py" <<'PY'
INPUT_PATH = "../input.txt"
SAMPLE_PATH = "../sample.txt"
PY

for part in 1 2; do
cat > "$dir/py/part$part.py" <<'PY'
import sys

from config import INPUT_PATH, SAMPLE_PATH


def solve(lines):
    # your code here
    return None


if __name__ == "__main__":
    # python3 partN.py        -> real input
    # python3 partN.py sample -> sample input
    path = SAMPLE_PATH if "sample" in sys.argv[1:] else INPUT_PATH
    with open(path) as f:
        lines = f.read().splitlines()
    print(solve(lines))
PY

cat > "$dir/go/part$part/main.go" <<'GO'
package main

import (
	"bufio"
	"fmt"
	"os"
)

func solve(lines []string) any {
	// your code here
	return nil
}

func main() {
	// go run ./partN        -> real input
	// go run ./partN sample -> sample input
	path := "../input.txt"
	if len(os.Args) > 1 && os.Args[1] == "sample" {
		path = "../sample.txt"
	}

	f, err := os.Open(path)
	if err != nil {
		fmt.Fprintln(os.Stderr, err)
		os.Exit(1)
	}
	defer f.Close()

	var lines []string
	sc := bufio.NewScanner(f)
	sc.Buffer(make([]byte, 1024*1024), 1024*1024) // allow very long lines
	for sc.Scan() {
		lines = append(lines, sc.Text())
	}

	fmt.Println(solve(lines))
}
GO
done

echo "created $dir"
echo "paste your input into input.txt and the example into sample.txt"
