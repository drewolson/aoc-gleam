import aoc/util/li
import gleam/int
import gleam/list
import gleam/result
import gleam/string

fn match_chunk(
  pattern: List(String),
  chunk: List(String),
  acc: List(String),
) -> #(Bool, List(String)) {
  case pattern, chunk {
    [x, ..xs], [y, ..ys] if x == "?" -> match_chunk(xs, ys, list.prepend(acc, y))
    [x, ..xs], [y, ..ys] if y == "?" -> match_chunk(xs, ys, list.prepend(acc, x))
    [x, ..xs], [y, ..ys] if x == y -> match_chunk(xs, ys, list.prepend(acc, x))
    [x, ..], [y, ..] if x != y -> #(False, pattern)
    _, _ -> #(True, list.append(list.reverse(acc), pattern))
  }
}

fn is_matching(i: Int, pattern: List(String), rest: List(String)) -> Bool {
  case list.is_empty(rest) {
    True -> True
    False -> {
      let chunk = list.take(rest, i)
      case match_chunk(pattern, chunk, []) {
        #(False, _) -> False
        #(True, pattern) -> is_matching(i, pattern, list.drop(rest, i))
      }
    }
  }
}

fn min_count(barcode: String) -> Int {
  let b = string.split(barcode, "")
  let l = list.length(b)

  li.range(1, l)
  |> list.find(fn(i) { is_matching(i, list.take(b, i), list.drop(b, i)) })
  |> result.unwrap(-1)
}

pub fn part1(input: String) -> Int {
  input
  |> string.trim
  |> string.split("\n")
  |> list.map(min_count)
  |> int.sum
}

pub fn part2(input: String) -> Int {
  input
  |> string.trim
  |> string.split("\n")
  |> string.join("")
  |> min_count
}
