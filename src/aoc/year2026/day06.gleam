import aoc/util/parser.{type Parser}
import aoc/util/results
import gleam/dict.{type Dict}
import gleam/int
import gleam/list
import gleam/option.{None, Some}
import gleam/set
import pears/chars as ch
import pears/combinators as c

type Inst =
  #(Int, List(Int))

type Graph =
  Dict(Int, List(Int))

type Coord =
  #(Int, Int)

type Grid =
  Dict(Int, Coord)

fn upsert(g: Graph, k: Int, v: List(Int)) {
  dict.upsert(g, k, fn(o) {
    case o {
      Some(l) -> list.append(l, v)
      None -> v
    }
  })
}

fn p_inst() -> Parser(Inst) {
  use start <- c.then(ch.natural())
  use _ <- c.then(ch.string("-"))
  use ends <- c.then(c.sep_by1(ch.natural(), ch.string(",")))

  c.succeed(#(start, ends))
}

fn p_insts() -> Parser(List(Inst)) {
  c.sep_end_by1(p_inst(), ch.newline())
}

fn shrink(g: Graph) -> Graph {
  let edges =
    g
    |> dict.filter(fn(_, v) { list.length(v) == 2 || list.length(v) == 3 })
    |> dict.keys
    |> set.from_list

  g
  |> dict.filter(fn(k, _) { !set.contains(edges, k) })
  |> dict.map_values(fn(_, v) {
    list.filter(v, fn(i) { !set.contains(edges, i) })
  })
}

fn solve(g: Graph) -> Int {
  case dict.keys(g) {
    [k] -> k
    _ -> g |> shrink |> solve
  }
}

fn flood(g: Graph, grid: Grid) -> Grid {
  case dict.is_empty(g) {
    True -> grid
    False -> {
      let values = grid |> dict.values |> set.from_list
      let matches =
        g
        |> dict.map_values(fn(_, v) {
          v |> list.filter_map(fn(i) { dict.get(grid, i) })
        })
        |> dict.filter(fn(k, v) { v != [] && !dict.has_key(grid, k) })

      let grid =
        matches
        |> dict.fold(grid, fn(acc, k, v) {
          case v {
            [#(x1, y1), #(x2, y2)] ->
              dict.insert(acc, k, #(int.max(x1, x2), int.max(y1, y2)))
            [#(x, y)] -> {
              let a = set.contains(values, #(x + 1, y))
              let b = set.contains(values, #(x, y + 1))
              case a, b {
                True, False -> dict.insert(acc, k, #(x, y + 1))
                False, True -> dict.insert(acc, k, #(x + 1, y))
                _, _ -> acc
              }
            }
            _ -> acc
          }
        })

      let keys = grid |> dict.keys |> set.from_list
      let g = g |> dict.filter(fn(k, _) { !set.contains(keys, k) })

      flood(g, grid)
    }
  }
}

fn shift(grid: Grid, keys: Grid) -> Grid {
  let assert Ok(#(x, y)) = dict.get(grid, 1)
  let assert Ok(#(gx, gy)) = dict.get(keys, 1)
  let dx = gx - x
  let dy = gy - y

  dict.map_values(grid, fn(_, v) {
    let #(x, y) = v
    #(x + dx, y + dy)
  })
}

fn fill(g: Graph, origin: Int) -> List(Grid) {
  let assert Ok([a, b]) = dict.get(g, origin)

  let grid1 =
    dict.from_list([
      #(origin, #(0, 0)),
      #(a, #(0, 1)),
      #(b, #(1, 0)),
    ])
  let grid2 =
    dict.from_list([
      #(origin, #(0, 0)),
      #(b, #(0, 1)),
      #(a, #(1, 0)),
    ])

  let g = dict.filter(g, fn(k, _) { k != origin && k != a && k != b })

  [grid1, grid2] |> list.map(fn(grid) { flood(g, grid) })
}

fn matches(grid: Grid, keys: Grid) -> Bool {
  keys
  |> dict.to_list
  |> list.all(fn(p) {
    let #(k, v) = p
    dict.get(grid, k) == Ok(v)
  })
}

fn solve2(g: Graph, keys: Grid, goal: Int) -> #(Int, Int) {
  let corners =
    g
    |> dict.filter(fn(_, v) { list.length(v) == 2 })
    |> dict.keys

  let grid =
    corners
    |> list.flat_map(fn(c) { fill(g, c) })
    |> list.map(fn(g) { shift(g, keys) })
    |> list.find(fn(g) { matches(g, keys) })
    |> results.assert_ok

  grid |> dict.get(goal) |> results.assert_ok
}

pub fn part1(input: String) -> Int {
  input
  |> parser.go_all(p_insts())
  |> list.fold(dict.new(), fn(acc, inst) {
    let #(s, es) = inst
    let acc = upsert(acc, s, es)
    list.fold(es, acc, fn(acc, e) { upsert(acc, e, [s]) })
  })
  |> solve
}

pub fn part2(input: String, keys: Grid, goal: Int) -> #(Int, Int) {
  input
  |> parser.go_all(p_insts())
  |> list.fold(dict.new(), fn(acc, inst) {
    let #(s, es) = inst
    let acc = upsert(acc, s, es)
    list.fold(es, acc, fn(acc, e) { upsert(acc, e, [s]) })
  })
  |> solve2(keys, goal)
}
