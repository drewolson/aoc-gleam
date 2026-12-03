import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/pair
import gleam/string

type Coord =
  #(Int, Int)

type Grid =
  Dict(Coord, String)

fn parse(input: String) -> Grid {
  input
  |> string.trim
  |> string.split("\n")
  |> list.index_fold(dict.new(), fn(grid, line, y) {
    line
    |> string.split("")
    |> list.index_fold(grid, fn(g, c, x) { dict.insert(g, #(x, y), c) })
  })
}

fn square1(grid: Grid, size: Int, c: Coord) -> Int {
  let #(x, y) = c

  int.range(1, size, 0, fn(squares, i) {
    let b =
      [#(x, y), #(x + i, y), #(x, y + i), #(x + i, y + i)]
      |> list.map(fn(coord) { dict.get(grid, coord) })
      |> list.all(fn(v) { v == Ok("#") })

    case b {
      True -> squares + 1
      False -> squares
    }
  })
}

fn square2(grid: Grid, size: Int, c: Coord) -> Int {
  let #(x, y) = c

  int.range(1, size, 0, fn(count, i) {
    int.range(0, size, count, fn(count, r) {
      let b =
        [#(x, y), #(x + i, y - r), #(x + r, y + i), #(x + i + r, y + i - r)]
        |> list.map(fn(coord) { dict.get(grid, coord) })
        |> list.all(fn(v) { v == Ok("#") })

      case b {
        True -> count + 1
        False -> count
      }
    })
  })
}

fn count(grid: Grid, size: Int, f: fn(Grid, Int, Coord) -> Int) -> Int {
  grid
  |> dict.filter(fn(_, v) { v == "#" })
  |> dict.keys
  |> list.fold(0, fn(count, c) { count + f(grid, size, c) })
}

fn solve(input: String, f: fn(Grid, Int, Coord) -> Int) -> Int {
  let grid = parse(input)
  let assert Ok(size) =
    grid |> dict.keys |> list.map(pair.first) |> list.max(int.compare)

  count(grid, size + 1, f)
}

pub fn part1(input: String) -> Int {
  solve(input, square1)
}

pub fn part2(input: String) -> Int {
  solve(input, square2)
}
