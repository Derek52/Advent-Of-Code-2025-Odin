package one

import "core:fmt"
import "core:strings"
import "core:strconv"

Move :: struct {
  left: bool,
  distance: i32
}

@(private="file")
input :: #load("input_day_one.txt")

main :: proc() {
  // Convert bytes to string
  input_str := string(input)
  
  // Split by newline and iterate line by line
  lines := strings.split(input_str, "\n")
  defer delete(lines)
  
  dial : i32 = 50
  dialCounter : i32 = 0

  for line in lines {
    move := splitMove(line)
    dial = calculateDialMove(dial, move)
    if (dial < 0 || dial > 99) {
      //my first attempt here failed, because I was simply adding/subtracting 100
      //there were some triple digit spins that threw the dial out of wack by more than one hundred, so the modulo
      //is necessary
      dial = ((dial % 100) + 100) % 100
    }

    if (dial == 0) {
      dialCounter += 1
    }
  }

  fmt.println(dialCounter)
}

calculateDialMove :: proc(dial: i32, move: Move) -> i32 {
  dialPos := dial
  if (move.left) {
    dialPos -= move.distance
  } else {
    dialPos += move.distance
  }
  return dialPos
}

splitMove :: proc(move: string) -> Move {
  left: bool

  if (move[0] == 'L') {
    left = true
  } else {
    left = false
  }
  
  distance_str := move[1:]
  distance, _ := strconv.parse_int(distance_str, 10)
  
  return Move{left = left, distance = i32(distance)}
}
