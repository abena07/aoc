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
