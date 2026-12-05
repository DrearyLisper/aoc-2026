import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/option
import gleam/set
import gleam/string
import utils

pub fn part01(content: String) -> String {
  let lines = string.split(content, on: "\n")

  let search = fn(line: String) -> Int {
    let n = string.length(line)
    let line_chars = string.split(line, on: "")

    let search_impl = fn(pl) -> Bool {
      list.zip(utils.range(0, n), line_chars)
      |> list.fold(dict.new(), fn(d, i_c) {
        case i_c.1 {
          "?" -> d
          _ ->
            dict.upsert(d, i_c.0 % pl, fn(x) {
              case x {
                option.None -> set.new() |> set.insert(i_c.1)
                option.Some(s) -> s |> set.insert(i_c.1)
              }
            })
        }
      })
      |> dict.values()
      |> list.map(fn(i) { set.size(i) == 1 })
      |> list.all(fn(i) { i })
    }

    utils.range(1, n + 1)
    |> list.map(search_impl)
    |> list.zip(utils.range(1, n + 1))
    |> list.drop_while(fn(x) { !x.0 })
    |> list.first()
    |> utils.unwrap
    |> fn(c) { c.1 }
  }

  lines
  |> list.map(search)
  |> list.fold(0, fn(a, b) { a + b })
  |> int.to_string
}

pub fn part02(content: String) -> String {
  let lines = string.split(content, on: "\n")

  let search = fn(line: String) -> Int {
    let n = string.length(line)
    let line_chars = string.split(line, on: "")

    let search_impl = fn(pl) -> Bool {
      list.zip(utils.range(0, n), line_chars)
      |> list.fold(dict.new(), fn(d, i_c) {
        case i_c.1 {
          "?" -> d
          _ ->
            dict.upsert(d, i_c.0 % pl, fn(x) {
              case x {
                option.None -> set.new() |> set.insert(i_c.1)
                option.Some(s) -> s |> set.insert(i_c.1)
              }
            })
        }
      })
      |> dict.values()
      |> list.map(fn(i) { set.size(i) == 1 })
      |> list.all(fn(i) { i })
    }

    utils.range(1, 1738 + 1)
    |> list.map(search_impl)
    |> list.zip(utils.range(1, n + 1))
    |> list.drop_while(fn(x) { !x.0 })
    |> list.first()
    |> utils.unwrap
    |> fn(c) { c.1 }
  }

  string.join(lines, with: "")
  |> search
  |> int.to_string
}

pub fn main() {
  let assert Ok(content) = utils.read_input("04")
  io.println(part01(content))
  io.println(part02(content))
}
