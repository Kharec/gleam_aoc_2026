import aoc/input
import gleam/int
import gleam/io
import gleam/list
import gleam/set
import gleam/string
import simplifile

pub fn main() -> Nil {
  case input.read(3) {
    Ok(contents) -> {
      let data = custom_parse(contents)
      io.println("Part 1: " <> int.to_string(part1(data)))
      io.println("Part 2: " <> int.to_string(part2(data)))
    }
    Error(error) ->
      io.println_error(
        "Could not read day 3 input: " <> simplifile.describe_error(error),
      )
  }
}

pub fn custom_parse(input: String) -> set.Set(#(Int, Int)) {
  input
  |> string.trim
  |> string.split("\n")
  |> list.index_fold(set.new(), fn(trees, line, y) {
    line
    |> string.trim
    |> string.to_graphemes
    |> list.index_fold(trees, fn(acc, char, x) {
      case char {
        "#" -> set.insert(acc, #(x, y))
        _ -> acc
      }
    })
  })
}

pub fn part1(_trees: set.Set(#(Int, Int))) -> Int {
  0
}

pub fn part2(_trees: set.Set(#(Int, Int))) -> Int {
  0
}
