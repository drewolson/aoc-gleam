import aoc/year2026/day01
import aoc/year2026/day02
import aoc/year2026/day03
import aoc/year2026/day04
import aoc/year2026/day05
import gleam/string

pub fn run(input: String, day: Int, part: Int) -> String {
  case day, part {
    1, 1 -> input |> day01.part1 |> string.inspect
    1, 2 -> input |> day01.part2 |> string.inspect
    2, 1 -> input |> day02.part1 |> string.inspect
    2, 2 -> input |> day02.part2 |> string.inspect
    3, 1 -> input |> day03.part1 |> string.inspect
    3, 2 -> input |> day03.part2 |> string.inspect
    4, 1 -> input |> day04.part1 |> string.inspect
    5, 1 -> input |> day05.part1 |> string.inspect
    5, 2 -> input |> day05.part2 |> string.inspect
    _, _ ->
      "Unknown day and part for 2026: day "
      <> string.inspect(day)
      <> ", part "
      <> string.inspect(part)
  }
}
