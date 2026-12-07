import aoc/year2026/day07 as solution

const input =
  "A is at 10606,13707
B is +17,-161 from A
C is -91,+60 from D
E is at 10379,13888
G is +0,-0 from H
SHOVEL is between F and C
F is at 9960,13817
D is between E and B
"

pub fn part1_test() {
  assert solution.part1(input) == #(10_185, 13_797)
}
