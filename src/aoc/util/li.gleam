import gleam/dict.{type Dict}
import gleam/function
import gleam/int
import gleam/list

pub fn counts(list: List(a)) -> Dict(a, Int) {
  list
  |> list.group(function.identity)
  |> dict.map_values(fn(_, v) { list.length(v) })
}

pub fn range(start: Int, end: Int) -> List(Int) {
  int.range(start, end + 1, [], list.prepend) |> list.reverse
}
