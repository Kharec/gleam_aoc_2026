import aoc/input
import gleam/int
import gleam/io
import gleam/list
import gleam/set
import gleam/string
import simplifile

pub type Button {
  Append(String)
  Multiply(Int)
  Divide(Int)
  Replace(String, String)
  Octal
  Backspace
}

pub fn main() -> Nil {
  case input.read(5) {
    Ok(contents) -> {
      let data = custom_parse(contents)
      io.println("Part 1: " <> int.to_string(part1(data)))
      io.println("Part 2: " <> int.to_string(part2(data)))
    }
    Error(error) ->
      io.println_error(
        "Could not read day 5 input: " <> simplifile.describe_error(error),
      )
  }
}

pub fn custom_parse(input: String) -> List(Button) {
  input
  |> string.replace("\n", with: " ")
  |> string.split(" ")
  |> list.filter_map(fn(button) {
    case string.trim(button) {
      "" -> Error(Nil)
      button -> Ok(parse_button(button))
    }
  })
}

fn parse_button(button: String) -> Button {
  let operation =
    button
    |> string.drop_start(1)
    |> string.drop_end(1)

  case operation {
    "oct" -> Octal
    "bksp" -> Backspace
    "*" <> amount -> {
      let assert Ok(amount) = int.parse(amount)
      Multiply(amount)
    }
    "/" <> amount -> {
      let assert Ok(amount) = int.parse(amount)
      Divide(amount)
    }
    _ ->
      case string.split(operation, "->") {
        [from, to] -> Replace(from, to)
        _ -> Append(operation)
      }
  }
}

pub fn part1(buttons: List(Button)) -> Int {
  reachable_values(buttons, set.from_list([0]), 3)
  |> sum
}

pub fn part2(buttons: List(Button)) -> Int {
  let initial = set.from_list([0])
  reachable_all_values(buttons, initial, initial)
  |> sum
}

fn sum(values: set.Set(Int)) -> Int {
  set.fold(values, 0, fn(total, value) { total + value })
}

fn reachable_all_values(
  buttons: List(Button),
  frontier: set.Set(Int),
  visited: set.Set(Int),
) -> set.Set(Int) {
  case set.is_empty(frontier) {
    True -> visited
    False -> {
      let next_frontier =
        set.fold(frontier, set.new(), fn(next_frontier, value) {
          list.fold(buttons, next_frontier, fn(next_frontier, button) {
            let next_value = press(button, value)
            let next_value = case next_value > 9999 {
              True -> value
              False -> next_value
            }

            case set.contains(visited, next_value) {
              True -> next_frontier
              False -> set.insert(next_frontier, next_value)
            }
          })
        })

      reachable_all_values(
        buttons,
        next_frontier,
        set.union(visited, next_frontier),
      )
    }
  }
}

fn reachable_values(
  buttons: List(Button),
  values: set.Set(Int),
  remaining_presses: Int,
) -> set.Set(Int) {
  case remaining_presses {
    0 -> values
    _ -> {
      let next_values =
        set.fold(values, values, fn(next_values, value) {
          list.fold(buttons, next_values, fn(next_values, button) {
            set.insert(next_values, press(button, value))
          })
        })

      reachable_values(buttons, next_values, remaining_presses - 1)
    }
  }
}

fn press(button: Button, value: Int) -> Int {
  case button {
    Append(digits) -> {
      let digits = case value {
        0 -> digits
        _ -> int.to_string(value) <> digits
      }
      let assert Ok(value) = int.parse(digits)
      value
    }
    Multiply(factor) -> value * factor
    Divide(divisor) -> value / divisor
    Replace(from, to) -> {
      let assert Ok(value) =
        value
        |> int.to_string
        |> string.replace(from, with: to)
        |> int.parse
      value
    }
    Octal -> {
      let assert Ok(value) = value |> int.to_base8 |> int.parse
      value
    }
    Backspace -> value / 10
  }
}
