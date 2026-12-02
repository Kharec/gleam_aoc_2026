import day02

pub fn part1_test() {
  assert day02.part1(day02.custom_parse("obbvb")) == 16
  assert day02.part1(day02.custom_parse("roygbv")) == 11
  assert day02.part1(day02.custom_parse("vbgyor")) == 30
  assert day02.part1(day02.custom_parse("vvvvvv")) == 35
}

pub fn part2_test() {
  assert day02.part2(day02.custom_parse("rybryb")) == 32
  assert day02.part2(day02.custom_parse("vrvbvg")) == 33
  assert day02.part2(day02.custom_parse("groovyyoyo")) == 55
  assert day02.part2(day02.custom_parse("roygbvroygbvroygbv")) == 103
}
