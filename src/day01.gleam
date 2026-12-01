import aoc/input
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import simplifile

pub fn main() -> Nil {
  case input.read(1) {
    Ok(contents) -> {
      let data = custom_parse(contents)
      io.println("Part 1: " <> int.to_string(part1(data)))
      io.println("Part 2: " <> int.to_string(part2(data)))
    }
    Error(error) ->
      io.println_error(
        "Could not read day 1 input: " <> simplifile.describe_error(error),
      )
  }
}

pub fn custom_parse(input: String) -> List(Int) {
  input
  |> string.split("\n")
  |> list.filter_map(fn(line) {
    line
    |> string.trim
    |> int.parse
  })
}

pub fn part1(input: List(Int)) -> Int {
  let frequencies =
    list.fold(input, dict.new(), fn(frequencies, id) {
      dict.upsert(frequencies, id, fn(count) {
        case count {
          Some(count) -> count + 1
          None -> 1
        }
      })
    })

  frequencies
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.take(3)
  |> list.fold(1, fn(product, entry) { product * entry.0 })
}

pub fn part2(input: List(Int)) -> Int {
  let frequencies =
    list.fold(input, dict.new(), fn(frequencies, id) {
      dict.upsert(frequencies, id, fn(count) {
        case count {
          Some(count) -> count + 1
          None -> 1
        }
      })
    })

  frequencies
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.reverse
  |> list.take(3)
  |> list.fold(1, fn(product, entry) { product * entry.0 })
}
