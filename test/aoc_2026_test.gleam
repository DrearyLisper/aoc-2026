import day01/main as day01
import day02/main as day02
import day03/main as day03
import day04/main as day04
import gleeunit
import utils

pub fn main() -> Nil {
  gleeunit.main()
}

pub fn day01_part1_test() {
  let assert Ok(content) = utils.read_input("01")

  assert day01.part01(content) == "16309368"
}

pub fn day01_part2_test() {
  let assert Ok(content) = utils.read_input("01")

  assert day01.part02(content) == "60294190"
}

pub fn day02_part1_test() {
  let assert Ok(content) = utils.read_input("02")

  assert day02.part01(content) == "3645"
}

pub fn day02_part2_test() {
  let assert Ok(content) = utils.read_input("02")

  assert day02.part02(content) == "5887"
}

pub fn day03_part1_test() {
  let assert Ok(content) = utils.read_input("03")

  assert day03.part01(content) == "364"
}

pub fn day03_part2_test() {
  let assert Ok(content) = utils.read_input("03")

  assert day03.part02(content) == "1594"
}

pub fn day04_part1_test() {
  let assert Ok(content) = utils.read_input("04")

  assert day04.part01(content) == "7918"
}

pub fn day04_part2_test() {
  let assert Ok(content) = utils.read_input("04")

  assert day04.part02(content) == "1738"
}
