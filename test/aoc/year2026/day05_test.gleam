import aoc/year2026/day05 as solution
import unitest

const input = "[9] [*9] [/2] [1->9] [oct] [bksp]"

pub fn part1_test() {
  assert solution.part1(input) == 4268
}

pub fn part2_test() {
  use <- unitest.tag("slow")

  assert solution.part2(input) == 35_332_647
}
