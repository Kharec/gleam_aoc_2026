import aoc/input
import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option.{None, Some}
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

pub fn part1(trees: set.Set(#(Int, Int))) -> Int {
  let rows = group_by_row(trees)

  dict.fold(rows, 0, fn(total, y, xs) { count_row_squares(trees, y, xs, total) })
}

pub fn part2(trees: set.Set(#(Int, Int))) -> Int {
  let matches =
    set.fold(trees, 0, fn(total, a) {
      set.fold(trees, total, fn(total, b) {
        case is_square_side(trees, a, b) {
          True -> total + 1
          False -> total
        }
      })
    })

  matches / 4
}

fn is_square_side(
  trees: set.Set(#(Int, Int)),
  a: #(Int, Int),
  b: #(Int, Int),
) -> Bool {
  let #(x1, y1) = a
  let #(x2, y2) = b
  let dx = x2 - x1
  let dy = y2 - y1

  a != b
  && set.contains(trees, #(x1 - dy, y1 + dx))
  && set.contains(trees, #(x2 - dy, y2 + dx))
}

fn group_by_row(trees: set.Set(#(Int, Int))) -> dict.Dict(Int, List(Int)) {
  set.fold(trees, dict.new(), fn(rows, tree) {
    let #(x, y) = tree
    dict.upsert(rows, y, fn(xs) {
      case xs {
        Some(xs) -> [x, ..xs]
        None -> [x]
      }
    })
  })
}

fn count_row_squares(
  trees: set.Set(#(Int, Int)),
  y: Int,
  xs: List(Int),
  acc: Int,
) -> Int {
  case xs {
    [] | [_] -> acc
    [x1, ..rest] -> {
      let matches =
        list.count(rest, fn(x2) {
          let side = int.absolute_value(x2 - x1)
          set.contains(trees, #(x1, y + side))
          && set.contains(trees, #(x2, y + side))
        })
      count_row_squares(trees, y, rest, acc + matches)
    }
  }
}
