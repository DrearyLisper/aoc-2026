import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/result
import gleam/string
import utils

pub fn part01(content: String) -> String {
  let increment = fn(x) {
    case x {
      option.Some(i) -> i + 1
      option.None -> 0
    }
  }
  string.split(content, on: "\n")
  |> list.map(int.parse)
  |> result.values
  |> list.fold(from: dict.new(), with: fn(d, k) { dict.upsert(d, k, increment) })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(b.1, a.1) })
  |> list.take(3)
  |> list.fold(1, fn(r, i) { r * i.0 })
  |> int.to_string
}

pub fn part02(content: String) -> String {
  let increment = fn(x) {
    case x {
      option.Some(i) -> i + 1
      option.None -> 0
    }
  }
  string.split(content, on: "\n")
  |> list.map(int.parse)
  |> result.values
  |> list.fold(from: dict.new(), with: fn(d, k) { dict.upsert(d, k, increment) })
  |> dict.to_list
  |> list.sort(fn(a, b) { int.compare(a.1, b.1) })
  |> list.take(3)
  |> list.fold(1, fn(r, i) { r * i.0 })
  |> int.to_string
}

pub fn main() {
  let assert Ok(content) = utils.read_input("01")
  io.println(part01(content))
  io.println(part02(content))
}
