import gleam/string
import gleam/yielder.{type Yielder, Done, Next}

fn take_rev(source: Yielder(a), n: Int, acc: List(a)) -> List(a) {
  case n, yielder.step(source) {
    n, Next(h, t) if n != 0 -> take_rev(t, n - 1, [h, ..acc])
    _, _ -> acc
  }
}

fn expand(source: Yielder(String), n: Int) -> Yielder(String) {
  let items = take_rev(source, n, [])
  let source = yielder.append(source, yielder.from_list(items))

  case yielder.step(source) {
    Done -> yielder.empty()
    Next(h, t) -> {
      use <- yielder.yield(h)
      expand(t, n + 1)
    }
  }
}

pub fn part1(seed: String, start: Int, length: Int) -> String {
  seed
  |> string.split("")
  |> yielder.from_list
  |> expand(1)
  |> yielder.drop(start - 1)
  |> yielder.take(length)
  |> yielder.to_list
  |> string.join("")
}

pub fn part2(_input: String) -> Int {
  2
}
