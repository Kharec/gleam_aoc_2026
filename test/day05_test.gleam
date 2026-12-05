import day05

const sample_input: String = "[9] [*9] [/2] [1->9] [oct] [bksp]"

pub fn part1_test() {
  assert day05.part1(day05.custom_parse(sample_input)) == 4268
}

pub fn part2_test() {
  assert day05.part2(day05.custom_parse(sample_input)) == 35_332_647
}

pub fn part2_four_digit_limit_test() {
  assert day05.part2(day05.custom_parse("[9]")) == 11_106
}

pub fn empty_input_test() {
  assert day05.part1(day05.custom_parse("")) == 0
}
