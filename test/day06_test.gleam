import day06

const sample_input: String =
  "7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3"

pub fn part1_test() {
  assert day06.part1(day06.custom_parse(sample_input)) == 6
}

pub fn part2_test() {
  let anchors = [
    #(1, #(11, 20)),
    #(2, #(10, 22)),
    #(3, #(12, 20)),
  ]

  assert day06.part2(day06.custom_parse(sample_input), anchors, 7) == #(12, 22)
}
