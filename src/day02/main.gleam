import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import utils

pub fn part01(content: String) -> String {
  let positions =
    dict.from_list([
      #("r", 0),
      #("o", 1),
      #("y", 2),
      #("g", 3),
      #("b", 4),
      #("v", 5),
    ])

  let f = fn(position, move) {
    let index = position % 6
    let assert Ok(move_index) = dict.get(positions, move)
    case move_index > index {
      True -> position + { move_index - index }
      False -> position + { 6 - { index - move_index } }
    }
  }

  string.split(content, on: "")
  |> list.fold(0, f)
  |> int.to_string
}

pub fn part02(content: String) -> String {
  let positions =
    dict.from_list([
      #("r", 0),
      #("o", 1),
      #("y", 2),
      #("g", 3),
      #("b", 4),
      #("v", 5),
    ])

  let o = fn(a, b) {
    let assert Ok(ai) = dict.get(positions, a)
    let assert Ok(bi) = dict.get(positions, b)

    let ai = case ai {
      0 -> 6
      _ -> ai
    }

    let bi = case bi {
      0 -> 6
      _ -> bi
    }

    int.compare(bi, ai)
  }

  let f = fn(position, move) {
    let index = position % 6
    let assert Ok(move_index) = dict.get(positions, move)
    case move_index > index {
      True -> position + { move_index - index }
      False -> position + { 6 - { index - move_index } }
    }
  }

  string.split(content, on: "")
  |> list.sort(o)
  |> list.fold(0, f)
  |> int.to_string
}

pub fn main() {
  let assert Ok(content) = utils.read_input("02")
  io.println(part01(content))
  io.println(part02(content))
}
