import day01/main as day01
import gleeunit
import utils

pub fn main() -> Nil {
  gleeunit.main()
}

// gleeunit test functions end in `_test`
pub fn hello_world_test() {
  let name = "Joe"
  let greeting = "Hello, " <> name <> "!"

  assert greeting == "Hello, Joe!"
}

// Known answers from README.md
pub fn day01_part1_test() {
  let assert Ok(content) = utils.read_input("01")

  assert day01.part01(content) == "16309368"
}

pub fn day01_part2_test() {
  let assert Ok(content) = utils.read_input("01")

  assert day01.part02(content) == "60294190"
}
