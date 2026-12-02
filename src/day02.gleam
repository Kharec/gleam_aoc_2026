import aoc/input
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
import gleam/string
import simplifile

pub fn main() -> Nil {
  case input.read(2) {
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
  |> string.to_graphemes
  |> list.filter_map(fn(color) {
    case color {
      "r" -> Ok(0)
      "o" -> Ok(1)
      "y" -> Ok(2)
      "g" -> Ok(3)
      "b" -> Ok(4)
      "v" -> Ok(5)
      _ -> Error(Nil)
    }
  })
}

pub fn part1(instructions: List(Int)) -> Int {
  let #(_, total_distance) =
    list.fold(instructions, #(0, 0), fn(state, instruction) {
      let #(current_color, total_distance) = state
      let distance = case instruction > current_color {
        True -> instruction - current_color
        False -> 6 - current_color + instruction
      }
      #(instruction, total_distance + distance)
    })

  total_distance
}

pub fn part2(instructions: List(Int)) -> Int {
  let counts =
    list.fold(instructions, dict.new(), fn(counts, instruction) {
      dict.upsert(counts, instruction, fn(count) {
        case count {
          Some(count) -> count + 1
          None -> 1
        }
      })
    })

  maximize_distance(counts, 0, 0)
}

fn maximize_distance(
  counts: dict.Dict(Int, Int),
  current_color: Int,
  total_distance: Int,
) -> Int {
  case dict.is_empty(counts) {
    True -> total_distance
    False -> {
      let #(next_color, distance) =
        dict.fold(counts, #(0, 0), fn(best, instruction, _count) {
          let #(_, best_distance) = best
          let distance = case instruction > current_color {
            True -> instruction - current_color
            False -> 6 - current_color + instruction
          }

          case distance > best_distance {
            True -> #(instruction, distance)
            False -> best
          }
        })

      let assert Ok(count) = dict.get(counts, next_color)
      let remaining_counts = case count {
        1 -> dict.delete(counts, next_color)
        _ -> dict.insert(counts, next_color, count - 1)
      }

      maximize_distance(remaining_counts, next_color, total_distance + distance)
    }
  }
}
