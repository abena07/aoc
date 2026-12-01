package main

import (
	"bufio"
	"fmt"
	"os"
	"strconv"
)

func solve(lines []string) any {
	// your code here
	var intSlice []int
	for _, s := range lines {
		num, err := strconv.Atoi(s)
		if err != nil {
			panic(err)
		}
		intSlice = append(intSlice, num)
	}

	freq := make(map[int]int)
	for _, num := range intSlice {
		freq[num]++
	}
	//{57:6, 55:1, 76:4, 78:3, 45:2, 43:5}
	ans := 1
	for range 3 {

		bestCount, bestId := 0, 0

		for id, count := range freq {
			if count > bestCount {
				bestCount, bestId = count, id
			}
		}
		ans *= bestId
		delete(freq, bestId)
	}

	return ans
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
