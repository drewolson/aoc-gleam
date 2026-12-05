import aoc/util/parser.{type Parser}
import aoc/util/results
import gleam/int
import gleam/list
import gleam/set.{type Set}
import gleam/string
import pears/chars as ch
import pears/combinators as c

type Button {
  Append(Int)
  Mult(Int)
  Div(Int)
  Replace(Int, Int)
  Oct
  Bksp
}

fn p_append() -> Parser(Button) {
  ch.string("[")
  |> c.skip_then(ch.integer())
  |> c.then_skip(ch.string("]"))
  |> c.map(Append)
}

fn p_mult() -> Parser(Button) {
  ch.string("[*")
  |> c.skip_then(ch.integer())
  |> c.then_skip(ch.string("]"))
  |> c.map(Mult)
}

fn p_div() -> Parser(Button) {
  ch.string("[/")
  |> c.skip_then(ch.integer())
  |> c.then_skip(ch.string("]"))
  |> c.map(Div)
}

fn p_replace() -> Parser(Button) {
  use a <- c.then(
    ch.string("[")
    |> c.skip_then(ch.integer())
    |> c.then_skip(ch.string("->")),
  )
  use b <- c.then(c.then_skip(ch.integer(), ch.string("]")))

  c.succeed(Replace(a, b))
}

fn p_oct() -> Parser(Button) {
  ch.string("[oct]") |> c.replace(Oct)
}

fn p_bksp() -> Parser(Button) {
  ch.string("[bksp]") |> c.replace(Bksp)
}

fn p_button() -> Parser(Button) {
  c.choice([
    p_append(),
    p_mult(),
    p_div(),
    p_oct(),
    p_replace(),
    p_bksp(),
  ])
}

fn p_buttons() -> Parser(List(Button)) {
  c.sep_by1(p_button(), ch.whitespace1())
}

fn parse(input: String) -> List(Button) {
  parser.go_all(input, p_buttons())
}

fn press_button(button: Button, i: Int) -> Int {
  case button {
    Append(n) -> i * 10 + n
    Mult(n) -> i * n
    Div(n) -> i / n
    Replace(a, b) -> {
      let a_s = int.to_string(a)
      let b_s = int.to_string(b)
      let i_s = int.to_string(i)
      string.replace(i_s, a_s, b_s) |> int.parse |> results.assert_ok
    }
    Oct -> i |> int.to_base8 |> int.parse |> results.assert_ok
    Bksp -> {
      let digits =
        i |> int.to_string |> string.split("") |> list.reverse |> list.drop(1)
      case digits {
        [] -> 0
        ds ->
          ds
          |> list.reverse
          |> string.join("")
          |> int.parse
          |> results.assert_ok
      }
    }
  }
}

fn press_buttons1(
  buttons: List(Button),
  nodes: List(#(Int, Int)),
  visited: Set(Int),
) -> Set(Int) {
  case nodes {
    [] -> visited
    [h, ..t] -> {
      let #(n, c) = h
      case set.contains(visited, n), c < 0 {
        True, _ -> press_buttons1(buttons, t, visited)
        False, True -> press_buttons1(buttons, t, visited)
        False, False -> {
          let visited = set.insert(visited, n)
          let next =
            buttons
            |> list.map(fn(b) { press_button(b, n) })
            |> list.filter(fn(n) { !set.contains(visited, n) })
            |> list.map(fn(n) { #(n, c - 1) })

          press_buttons1(buttons, list.append(nodes, next), visited)
        }
      }
    }
  }
}

fn press_buttons2(
  buttons: List(Button),
  nodes: List(Int),
  visited: Set(Int),
) -> Set(Int) {
  case nodes {
    [] -> visited
    [h, ..t] ->
      case set.contains(visited, h), h > 9999 {
        True, _ -> press_buttons2(buttons, t, visited)
        False, True -> press_buttons2(buttons, t, visited)
        False, False -> {
          let visited = set.insert(visited, h)
          let next =
            buttons
            |> list.map(fn(b) { press_button(b, h) })
            |> list.filter(fn(n) { !set.contains(visited, n) })

          press_buttons2(buttons, list.append(nodes, next), visited)
        }
      }
  }
}

pub fn part1(input: String) -> Int {
  input
  |> string.trim
  |> parse
  |> press_buttons1([#(0, 3)], set.new())
  |> set.to_list
  |> int.sum
}

pub fn part2(input: String) -> Int {
  input
  |> string.trim
  |> parse
  |> press_buttons2([0], set.new())
  |> set.to_list
  |> int.sum
}
