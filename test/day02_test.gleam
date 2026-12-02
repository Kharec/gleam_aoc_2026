import day02

pub fn part1_test() {
  assert day02.part1(day02.custom_parse("obbvb")) == 16
  assert day02.part1(day02.custom_parse("roygbv")) == 11
  assert day02.part1(day02.custom_parse("vbgyor")) == 30
  assert day02.part1(day02.custom_parse("vvvvvv")) == 35
}
