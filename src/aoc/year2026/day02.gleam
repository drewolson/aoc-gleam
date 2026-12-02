import gleam/dict
import gleam/int
import gleam/list
import gleam/pair
import gleam/string
import gleam/yielder.{type Yielder, Done, Next}

fn move(
  waypoints: Yielder(String),
  goal: String,
  moves: Int,
) -> #(Int, Yielder(String)) {
  case yielder.step(waypoints) {
    Done -> #(moves, waypoints)
    Next(next, _) if next == goal -> #(moves, waypoints)
    Next(_, rest) -> move(rest, goal, moves + 1)
  }
}

fn solve(program: List(String)) -> Int {
  let waypoints =
    ["r", "o", "y", "g", "b", "v"]
    |> yielder.from_list
    |> yielder.cycle

  program
  |> list.fold(#(0, waypoints), fn(acc, item) {
    let #(count, waypoints) = acc
    waypoints
    |> yielder.drop(1)
    |> move(item, count + 1)
  })
  |> pair.first
}

pub fn part1(input: String) -> Int {
  input |> string.trim |> string.split("") |> solve
}

pub fn part2(input: String) -> Int {
  let indicies =
    dict.from_list([
      #("r", 0),
      #("v", 1),
      #("b", 2),
      #("g", 3),
      #("y", 4),
      #("o", 5),
    ])

  input
  |> string.trim
  |> string.split("")
  |> list.sort(fn(a, b) {
    let assert Ok(x) = dict.get(indicies, a)
    let assert Ok(y) = dict.get(indicies, b)

    int.compare(x, y)
  })
  |> solve
}
