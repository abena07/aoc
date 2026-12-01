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
