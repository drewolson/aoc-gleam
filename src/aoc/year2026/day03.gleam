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

fn squares(grid: Grid, size: Int, c: Coord, rotate: Bool) -> Int {
  let #(x, y) = c
  let r_max = case rotate {
    False -> 1
    True -> size
  }

  int.range(1, size - int.max(x, y), 0, fn(count, i) {
    int.range(0, r_max, count, fn(count, r) {
      let b =
        [
          #(x, y),
          #(x + i, y - r),
          #(x + r, y + i),
          #(x + i + r, y + i - r),
        ]
        |> list.map(fn(coord) { dict.get(grid, coord) })
        |> list.all(fn(v) { v == Ok("#") })

      case b {
        True -> count + 1
        False -> count
      }
    })
  })
}

fn solve(input: String, rotate: Bool) -> Int {
  let grid = parse(input)
  let assert Ok(size) =
    grid |> dict.keys |> list.map(pair.first) |> list.max(int.compare)

  grid
  |> dict.filter(fn(_, v) { v == "#" })
  |> dict.keys
  |> list.map(fn(c) { squares(grid, size + 1, c, rotate) })
  |> int.sum
}

pub fn part1(input: String) -> Int {
  solve(input, False)
}

pub fn part2(input: String) -> Int {
  solve(input, True)
}
