import aoc/util/parser.{type Parser}
import gleam/dict.{type Dict}
import pears/chars as ch
import pears/combinators as c

type Incr {
  Incr(d: Dict(String, Val))
}

fn get(incr: Incr, key: String) -> #(Int, Int) {
  let assert Ok(f) = incr.d |> dict.get(key) as { "Could not get " <> key }
  f(incr)
}

type Val =
  fn(Incr) -> #(Int, Int)

fn p_location() -> Parser(#(String, Val)) {
  use key <- c.then(parser.letters())
  use _ <- c.then(ch.string(" is at "))
  use x <- c.then(ch.natural())
  use _ <- c.then(ch.string(","))
  use y <- c.then(parser.signed_int())

  c.succeed(#(key, fn(_incr) { #(x, y) }))
}

fn p_offset() -> Parser(#(String, Val)) {
  use key <- c.then(parser.letters())
  use _ <- c.then(ch.string(" is "))
  use dx <- c.then(parser.signed_int())
  use _ <- c.then(ch.string(","))
  use dy <- c.then(parser.signed_int())
  use _ <- c.then(ch.string(" from "))
  use p <- c.then(parser.letters())

  c.succeed(
    #(key, fn(incr) {
      let #(x, y) = get(incr, p)
      #(x + dx, y + dy)
    }),
  )
}

fn p_between() -> Parser(#(String, Val)) {
  use key <- c.then(parser.letters())
  use _ <- c.then(ch.string(" is between "))
  use a_key <- c.then(parser.letters())
  use _ <- c.then(ch.string(" and "))
  use b_key <- c.then(parser.letters())

  c.succeed(
    #(key, fn(incr) {
      let #(xa, ya) = get(incr, a_key)
      let #(xb, yb) = get(incr, b_key)
      #({ xa + xb } / 2, { ya + yb } / 2)
    }),
  )
}

fn p_inst() -> Parser(#(String, Val)) {
  c.choice([
    p_location(),
    p_offset(),
    p_between(),
  ])
}

fn p_insts() -> Parser(List(#(String, Val))) {
  c.sep_end_by1(p_inst(), ch.newline())
}

fn parse(input: String) -> Incr {
  Incr(input |> parser.go_all(p_insts()) |> dict.from_list)
}

pub fn part1(input: String) -> #(Int, Int) {
  let incr = parse(input)

  get(incr, "SHOVEL")
}
