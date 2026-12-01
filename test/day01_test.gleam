import day01

const sample_data: String =
  "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"

const expected_part1: Int = 186_276

const expected_part2: Int = 193_050

pub fn day01_test() {
  let data = day01.custom_parse(sample_data)
  assert day01.part1(data) == expected_part1
  assert day01.part2(data) == expected_part2
}

pub fn custom_parse_test() {
  assert day01.custom_parse("839\n144\n413\n") == [839, 144, 413]
  assert day01.custom_parse("") == []
  assert day01.custom_parse("  10 \r\n-20\r\n\n30") == [10, -20, 30]
}
