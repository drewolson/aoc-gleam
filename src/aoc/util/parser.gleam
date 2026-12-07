import aoc/util/results
import gleam/string
import pears
import pears/chars as ch
import pears/combinators as c

pub type Parser(a) =
  pears.Parser(String, a)

pub fn letters() -> Parser(String) {
  c.many0(ch.letter()) |> c.map(fn(ls) { string.join(ls, "") })
}

pub fn drop(p: Parser(a), f: fn() -> Parser(b)) -> Parser(b) {
  c.skip_then(p, c.lazy(f))
}

pub fn signed_int() -> Parser(Int) {
  use mult <- c.then(
    c.choice([
      ch.string("+") |> c.replace(1),
      ch.string("-") |> c.replace(-1),
      c.succeed(1),
    ]),
  )
  use i <- c.then(ch.natural())

  c.succeed(mult * i)
}

pub fn go(str: String, p: Parser(a)) -> a {
  let assert Ok(parsed) = pears.parse_string(str, p)
  parsed.value
}

pub fn go_all(str: String, p: Parser(a)) -> a {
  str
  |> pears.parse_string_all(p)
  |> results.assert_ok
}
