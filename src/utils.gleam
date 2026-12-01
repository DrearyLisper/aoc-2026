import filepath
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
