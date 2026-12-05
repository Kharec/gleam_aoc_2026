import day05

const sample_input: String = "[9] [*9] [/2] [1->9] [oct] [bksp]"

pub fn part1_test() {
  assert day05.part1(day05.custom_parse(sample_input)) == 4268
}

pub fn empty_input_test() {
  assert day05.part1(day05.custom_parse("")) == 0
}
