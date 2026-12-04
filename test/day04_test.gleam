import day04
import gleam/list

const sample_input: String =
  "rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???"

pub fn part1_test() {
  assert day04.part1(day04.custom_parse(sample_input)) == 16
}

pub fn instruction_counts_test() {
  list.each(
    [
      #("rgbrgbrgbr", 3),
      #("?rv", 2),
      #("o??v???y", 5),
      #("??bg?v??", 4),
      #("??b?????", 1),
      #("???", 1),
      #("r?b", 3),
    ],
    fn(test_case) {
      let #(barcode, expected) = test_case
      assert day04.part1([barcode]) == expected
    },
  )
}

pub fn custom_parse_test() {
  assert day04.custom_parse(sample_input)
    == ["rgbrgbrgbr", "?rv", "o??v???y", "??bg?v??", "??b?????", "???"]
  assert day04.custom_parse("") == []
  assert day04.custom_parse("rg?\r\n\r\n?rv\r\n") == ["rg?", "?rv"]
}
