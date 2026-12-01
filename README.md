# advent of code

this repo is where i track my advent of code progress. the goal is to get better at problem solving and get really fluent in my two main languages, python and go, while having fun with these puzzles.

## project structure

```
aoc/
├── 2024/
│   └── day{n}/
├── 2025/
│   └── day{n}/
│       └── py/
├── 2026/
│   └── day{n}/
│       ├── py/
│       │   ├── part1.py
│       │   ├── part2.py
│       │   └── config.py
│       ├── go/
│       │   ├── part1/main.go
│       │   └── part2/main.go
│       ├── input.txt
│       └── sample.txt
├── scripts/
│   └── new_day.sh
├── go.mod
└── README.md
```

each day has the input, the sample from the puzzle, and my solutions in both languages.

## my approach

from 2026, i solve each puzzle in python first, then rewrite it in go. python lets me get the idea down fast; rewriting in go makes me understand the logic properly instead of relying on whatever happens to work, and gets me comfortable writing go the go way.

## starting a new day

```
scripts/new_day.sh 2026 2
```

this creates the folder with empty python and go starters that just read the input. then paste your input into `input.txt` and the example into `sample.txt`.

## how to run my solutions

### python

```
cd 2026/day1/py
python3 part1.py           # real input
python3 part1.py sample    # sample input
python3 part2.py
```

### go

```
cd 2026/day1/go
go run ./part1             # real input
go run ./part1 sample      # sample input
go run ./part2
```

### inputs

every day folder has:

* `input.txt` → the real puzzle input
* `sample.txt` → the example from the puzzle

inputs are not committed (advent of code asks people not to share them), so they're in `.gitignore`.

## commit messages

```
<year> day<n> <langs> <parts>
```

for example:

```
2026 day2 py pt1
2026 day2 go pt1
2026 day2 py go pt1 pt2
```

## how i work

i try not to depend on ai for the solutions themselves. when i get stuck, i ask friends on discord. if i use ai, it is to clarify concepts or help me think through something the way an interviewer would.

## accountability

this repo keeps me honest. it helps me track my daily progress, see how my thinking evolves, and compare my python and go solutions side by side.

## license

this project is licensed under the mit license
