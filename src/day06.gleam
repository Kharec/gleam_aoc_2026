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
  case input.read(6) {
    Ok(contents) -> {
      let data = custom_parse(contents)
      io.println("Part 1: " <> int.to_string(part1(data)))
    }
    Error(error) ->
      io.println_error(
        "Could not read day 6 input: " <> simplifile.describe_error(error),
      )
  }
}

pub fn custom_parse(input: String) -> dict.Dict(Int, set.Set(Int)) {
  input
  |> string.split("\n")
  |> list.fold(dict.new(), fn(graph, line) {
    case string.trim(line) {
      "" -> graph
      line -> parse_connection(graph, line)
    }
  })
}

fn parse_connection(
  graph: dict.Dict(Int, set.Set(Int)),
  line: String,
) -> dict.Dict(Int, set.Set(Int)) {
  let assert [source, neighbours] = string.split(line, "-")
  let assert Ok(source) = int.parse(source)

  neighbours
  |> string.split(",")
  |> list.fold(graph, fn(graph, neighbour) {
    let assert Ok(neighbour) = int.parse(neighbour)
    graph
    |> add_neighbour(source, neighbour)
    |> add_neighbour(neighbour, source)
  })
}

fn add_neighbour(
  graph: dict.Dict(Int, set.Set(Int)),
  light: Int,
  neighbour: Int,
) -> dict.Dict(Int, set.Set(Int)) {
  dict.upsert(graph, light, fn(neighbours) {
    case neighbours {
      Some(neighbours) -> set.insert(neighbours, neighbour)
      None -> set.from_list([neighbour])
    }
  })
}

pub fn part1(graph: dict.Dict(Int, set.Set(Int))) -> Int {
  let corners =
    dict.fold(graph, set.new(), fn(corners, light, neighbours) {
      case set.size(neighbours) {
        2 -> set.insert(corners, light)
        _ -> corners
      }
    })

  find_middle(graph, corners, corners)
}

fn find_middle(
  graph: dict.Dict(Int, set.Set(Int)),
  frontier: set.Set(Int),
  visited: set.Set(Int),
) -> Int {
  let next_frontier =
    set.fold(frontier, set.new(), fn(next_frontier, light) {
      let assert Ok(neighbours) = dict.get(graph, light)
      set.fold(neighbours, next_frontier, fn(next_frontier, neighbour) {
        case set.contains(visited, neighbour) {
          True -> next_frontier
          False -> set.insert(next_frontier, neighbour)
        }
      })
    })

  case set.is_empty(next_frontier) {
    True -> {
      let assert [middle] = set.to_list(frontier)
      middle
    }
    False ->
      find_middle(graph, next_frontier, set.union(visited, next_frontier))
  }
}
