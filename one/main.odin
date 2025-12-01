package one

import "core:fmt"
import "core:strings"

@(private="file")
input :: #load("input_day_one.txt")

main :: proc() {
  // Convert bytes to string
  input_str := string(input)
  
  // Split by newline and iterate line by line
  lines := strings.split(input_str, "\n")
  defer delete(lines)
  
  for line in lines {
    fmt.println(line)
  }
}
