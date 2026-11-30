import gleam/int
import gleam/string
import simplifile

pub fn read(day: Int) -> Result(String, simplifile.FileError) {
  let day_name =
    day
    |> int.to_string
    |> string.pad_start(2, "0")

  simplifile.read(from: "src/day" <> day_name <> "/input.txt")
}
