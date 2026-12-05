import aoc/util/lists
import gleam/dict
import gleam/int
import gleam/list
import gleam/order.{type Order}
import gleam/string

fn solve(input: String, f: fn(#(Int, Int), #(Int, Int)) -> Order) -> Int {
  input
  |> string.split("\n")
  |> list.filter_map(int.parse)
  |> lists.counts
  |> dict.to_list
  |> list.sort(f)
  |> list.take(3)
  |> list.fold(1, fn(a, x) { a * x.0 })
}

pub fn part1(input: String) -> Int {
  solve(input, fn(a, b) { int.compare(-a.1, -b.1) })
}

pub fn part2(input: String) -> Int {
  solve(input, fn(a, b) { int.compare(a.1, b.1) })
}
