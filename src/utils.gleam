import filepath
import gleam/int
import gleam/list
import simplifile

pub fn read_input(day: String) -> Result(String, simplifile.FileError) {
  let path =
    "src/day"
    <> day
    |> filepath.join("input.txt")

  simplifile.read(path)
}

pub fn read_test(day: String) -> Result(String, simplifile.FileError) {
  let path =
    "src/day"
    <> day
    |> filepath.join("test.txt")

  simplifile.read(path)
}

pub fn unwrap(i: Result(a, e)) -> a {
  let assert Ok(i) = i
  i
}

pub fn range(a: Int, b: Int) -> List(Int) {
  int.range(a, b, [], list.prepend) |> list.reverse
}
