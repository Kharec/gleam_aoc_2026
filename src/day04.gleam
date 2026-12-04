import aoc/input
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import simplifile

pub fn main() -> Nil {
  case input.read(4) {
    Ok(contents) -> {
      let data = custom_parse(contents)
      io.println("Part 1: " <> int.to_string(part1(data)))
      io.println("Part 2: " <> int.to_string(part2(data)))
    }
    Error(error) ->
      io.println_error(
        "Could not read day 4 input: " <> simplifile.describe_error(error),
      )
  }
}

pub fn custom_parse(input: String) -> List(String) {
  input
  |> string.split("\n")
  |> list.filter_map(fn(line) {
    case string.trim(line) {
      "" -> Error(Nil)
      barcode -> Ok(barcode)
    }
  })
}

pub fn part1(barcodes: List(String)) -> Int {
  list.fold(barcodes, 0, fn(total, barcode) {
    total + minimum_instructions(barcode)
  })
}

pub fn part2(barcodes: List(String)) -> Int {
  barcodes
  |> string.concat
  |> minimum_instructions
}

fn minimum_instructions(barcode: String) -> Int {
  case string.to_graphemes(barcode) {
    [] -> 0
    colors -> find_minimum_period(colors, 1)
  }
}

fn find_minimum_period(colors: List(String), period: Int) -> Int {
  case has_period(colors, period) {
    True -> period
    False -> find_minimum_period(colors, period + 1)
  }
}

fn has_period(colors: List(String), period: Int) -> Bool {
  check_period(colors, period, 0, dict.new())
}

fn check_period(
  colors: List(String),
  period: Int,
  index: Int,
  seen: dict.Dict(Int, String),
) -> Bool {
  case colors {
    [] -> True
    [color, ..rest] -> {
      let next = fn(seen) { check_period(rest, period, index + 1, seen) }

      case color {
        "?" -> next(seen)
        _ -> {
          let residue = index % period
          case dict.get(seen, residue) {
            Ok(expected) ->
              case expected == color {
                True -> next(seen)
                False -> False
              }
            Error(Nil) -> next(dict.insert(seen, residue, color))
          }
        }
      }
    }
  }
}
