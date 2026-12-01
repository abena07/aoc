import sys
import heapq
from collections import defaultdict

from config import INPUT_PATH, SAMPLE_PATH


def solve(lines):
    # your code here
    # convert the input to an array
    # go through the array and store the input in a dictionary
    # the dict will hold {number: number of times they appear}
    # go through the dict and pick the one with the highest value
    # but i think we can  use a heap
    #
    counts = defaultdict(int)
    nums = [int(line) for line in lines]
    for num in nums:
        counts[num] += 1
    heap = [(-value, key) for key, value in counts.items()]
    heapq.heapify(heap)

    ans = 1
    for i in range(3):
        _, key = heapq.heappop(heap)
        print(key)
        ans *=  key
    return ans


if __name__ == "__main__":
    # python3 partN.py        -> real input
    # python3 partN.py sample -> sample input
    path = SAMPLE_PATH if "sample" in sys.argv[1:] else INPUT_PATH
    with open(path) as f:
        lines = f.read().splitlines()
    print(solve(lines))
