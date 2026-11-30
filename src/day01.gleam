import aoc/input
import gleam/int
import gleam/io
import simplifile

pub fn main() -> Nil {
  case input.read(1) {
    Ok(data) -> {
      io.println("Part 1: " <> int.to_string(part1(data)))
      io.println("Part 2: " <> int.to_string(part2(data)))
    }
    Error(error) ->
      io.println_error(
        "Could not read day 1 input: " <> simplifile.describe_error(error),
      )
  }
}

pub fn part1(_input: String) -> Int {
  // todo as "Implement day 1, part 1"
  0
}

pub fn part2(_input: String) -> Int {
  // todo as "Implement day 1, part 2"
  0
}
