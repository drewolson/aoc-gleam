import aoc/year2026/day01
import aoc/year2026/day02
import aoc/year2026/day03
import aoc/year2026/day04
import aoc/year2026/day05
import aoc/year2026/day06
import aoc/year2026/day07
import aoc/year2026/day08
import gleam/dict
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
    6, 1 -> input |> day06.part1 |> string.inspect
    6, 2 -> {
      let keys =
        dict.from_list([#(1, #(47, 30)), #(2, #(29, 59)), #(3, #(56, 35))])
      input |> day06.part2(keys, 2026) |> string.inspect
    }
    7, 1 -> input |> day07.part1 |> string.inspect
    8, 1 -> day08.part1("bdmwrvhq", 1514, 16) |> string.inspect
    8, 2 ->
      day08.part1("bdmwrvhq", 1514 + 100_000_000_000_000, 16) |> string.inspect
    _, _ ->
      "Unknown day and part for 2026: day "
      <> string.inspect(day)
      <> ", part "
      <> string.inspect(part)
  }
}
