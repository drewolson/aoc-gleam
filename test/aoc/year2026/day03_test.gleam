import aoc/year2026/day03 as solution

const input =
  "#.#.#
.....
#.#.#
.....
#.#.#
"

pub fn part1_test() {
  assert solution.part1(input) == 5
}

pub fn part2_test() {
  assert solution.part2(input) == 6
}
