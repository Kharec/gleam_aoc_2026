import day03
import gleam/list
import gleam/set

const one_square_1: String =
  "#...#
.....
.....
.....
#...#"

const one_square_2: String =
  ".#..#
.....
.....
.#..#
....."

const one_square_3: String =
  ".....
.....
.##..
.##..
....."

const one_square_4: String =
  "#.###
.##.#
##.##
.#.#.
.##.#"

const two_squares_1: String =
  "#..#
.##.
.##.
#..#"

const two_squares_2: String =
  "#...#
.....
..#.#
.....
#.#.#"

const two_squares_3: String =
  "#...#..
.......
..#...#
.......
#...#..
.......
..#...#"

const two_squares_4: String =
  ".##..
.##.#
.....
#.##.
..##."

const five_squares: String =
  "#.#.#
.....
#.#.#
.....
#.#.#"

const thirty_squares: String =
  "#####
#####
#####
#####
#####"

const one_rotated_square_1: String =
  ".#...
....#
.....
#....
...#."

const one_rotated_square_2: String =
  "..#..
.....
#...#
.....
..#.."

const one_rotated_square_3: String =
  "....#..
.......
#......
.......
......#
.......
..#...."

const six_squares_1: String =
  "#..#..#
.......
.......
#..#..#
.......
.......
#..#..#"

const six_squares_2: String =
  "..#....
....#..
.#....#
...#...
#....#.
..#....
....#.."

const one_hundred_ninety_six_squares: String =
  "#######
#######
#######
#######
#######
#######
#######"

pub fn part1_test() {
  assert_counts(
    [
      #(one_square_1, 1),
      #(one_square_2, 1),
      #(one_square_3, 1),
      #(one_square_4, 1),
      #(two_squares_1, 2),
      #(two_squares_2, 2),
      #(two_squares_3, 2),
      #(two_squares_4, 2),
      #(five_squares, 5),
      #(thirty_squares, 30),
    ],
    day03.part1,
  )
}

pub fn part2_test() {
  assert_counts(
    [
      #(one_square_1, 1),
      #(one_rotated_square_1, 1),
      #(one_rotated_square_2, 1),
      #(one_rotated_square_3, 1),
      #(six_squares_1, 6),
      #(six_squares_2, 6),
      #(one_square_4, 5),
      #(one_hundred_ninety_six_squares, 196),
    ],
    day03.part2,
  )
}

fn assert_counts(
  cases: List(#(String, Int)),
  solve: fn(set.Set(#(Int, Int))) -> Int,
) -> Nil {
  list.each(cases, fn(test_case) {
    let #(input, expected) = test_case
    assert solve(day03.custom_parse(input)) == expected
  })
}

pub fn custom_parse_test() {
  assert day03.custom_parse("") == set.new()
  assert day03.custom_parse(one_square_1)
    == set.from_list([#(0, 0), #(4, 0), #(0, 4), #(4, 4)])
  assert day03.custom_parse(".#.\r\n#.#\r\n")
    == set.from_list([#(1, 0), #(0, 1), #(2, 1)])
}
