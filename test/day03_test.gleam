import day03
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
  assert day03.part1(day03.custom_parse(one_square_1)) == 1
  assert day03.part1(day03.custom_parse(one_square_2)) == 1
  assert day03.part1(day03.custom_parse(one_square_3)) == 1
  assert day03.part1(day03.custom_parse(one_square_4)) == 1

  assert day03.part1(day03.custom_parse(two_squares_1)) == 2
  assert day03.part1(day03.custom_parse(two_squares_2)) == 2
  assert day03.part1(day03.custom_parse(two_squares_3)) == 2
  assert day03.part1(day03.custom_parse(two_squares_4)) == 2

  assert day03.part1(day03.custom_parse(five_squares)) == 5
  assert day03.part1(day03.custom_parse(thirty_squares)) == 30
}

pub fn part2_test() {
  assert day03.part2(day03.custom_parse(one_square_1)) == 1
  assert day03.part2(day03.custom_parse(one_rotated_square_1)) == 1
  assert day03.part2(day03.custom_parse(one_rotated_square_2)) == 1
  assert day03.part2(day03.custom_parse(one_rotated_square_3)) == 1

  assert day03.part2(day03.custom_parse(six_squares_1)) == 6
  assert day03.part2(day03.custom_parse(six_squares_2)) == 6

  assert day03.part2(day03.custom_parse(one_square_4)) == 5
  assert day03.part2(day03.custom_parse(one_hundred_ninety_six_squares)) == 196
}

pub fn custom_parse_test() {
  assert day03.custom_parse("") == set.new()
  assert day03.custom_parse(one_square_1)
    == set.from_list([#(0, 0), #(4, 0), #(0, 4), #(4, 4)])
  assert day03.custom_parse(".#.\r\n#.#\r\n")
    == set.from_list([#(1, 0), #(0, 1), #(2, 1)])
}
