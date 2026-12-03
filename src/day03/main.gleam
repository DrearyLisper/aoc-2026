import gleam/dict
import gleam/int
import gleam/io
import gleam/list
import gleam/string
import utils

fn unwrap(i: Result(a, e)) -> a {
  let assert Ok(i) = i
  i
}

fn range(a: Int, b: Int) -> List(Int) {
  int.range(a, b, [], list.prepend) |> list.reverse
}

pub fn part01(content: String) -> String {
  let forest =
    content
    |> string.split(on: "\n")
    |> list.map(string.split(_, on: ""))

  let height = list.length(forest)
  let width = list.first(forest) |> unwrap |> list.length

  let trees =
    list.zip(range(0, height), forest)
    |> list.map(fn(row) {
      row.1
      |> list.zip(range(0, width), _)
      |> list.filter_map(with: fn(i) {
        case i.1 {
          "#" -> Ok(#(row.0, i.0, i.1))
          _ -> Error(Nil)
        }
      })
    })
    |> list.flatten

  let trees_index =
    trees
    |> list.map(fn(t) { #(#(t.0, t.1), t.2) })
    |> dict.from_list

  trees
  |> list.map(fn(a) {
    #(a, list.filter(trees, fn(b) { { a.0 == b.0 } && { a.1 < b.1 } }))
  })
  |> list.map(fn(pairs) {
    let a = pairs.0
    list.map(pairs.1, fn(b) { #(a.0, a.1, b.1 - a.1) })
  })
  |> list.flatten
  |> list.filter(fn(z) {
    let a = #(z.0, z.1)
    let b = #(z.0, z.1 + z.2)
    let c = #(z.0 + z.2, z.1)
    let d = #(z.0 + z.2, z.1 + z.2)

    [a, b, c, d]
    |> list.map(dict.has_key(trees_index, _))
    |> list.all(fn(x) { x })
  })
  |> list.length
  |> int.to_string
}

pub fn part02(content: String) -> String {
  let forest =
    content
    |> string.split(on: "\n")
    |> list.map(string.split(_, on: ""))

  let height = list.length(forest)
  let width = list.first(forest) |> unwrap |> list.length

  let trees =
    list.zip(range(0, height), forest)
    |> list.map(fn(row) {
      row.1
      |> list.zip(range(0, width), _)
      |> list.filter_map(with: fn(i) {
        case i.1 {
          "#" -> Ok(#(row.0, i.0, i.1))
          _ -> Error(Nil)
        }
      })
    })
    |> list.flatten

  let trees_index =
    trees
    |> list.map(fn(t) { #(#(t.0, t.1), t.2) })
    |> dict.from_list

  trees
  |> list.map(fn(a) {
    #(a, list.filter(trees, fn(b) { { a.0 <= b.0 } && { a.1 < b.1 } }))
  })
  |> list.map(fn(pairs) {
    let a = pairs.0
    list.map(pairs.1, fn(b) { #(a.0, a.1, b.0 - a.0, b.1 - a.1) })
  })
  |> list.flatten
  |> list.filter(fn(z) {
    let a = #(z.0, z.1)
    let b = #(z.0 + z.2, z.1 + z.3)
    let c = #(z.0 + z.3 + z.2, z.1 + z.3 - z.2)
    let d = #(z.0 + z.3, z.1 - z.2)

    [a, b, c, d]
    |> list.map(dict.has_key(trees_index, _))
    |> list.all(fn(x) { x })
  })
  |> list.length
  |> int.to_string
}

pub fn main() {
  let assert Ok(content) = utils.read_input("03")
  io.println(part01(content))
  io.println(part02(content))
}
