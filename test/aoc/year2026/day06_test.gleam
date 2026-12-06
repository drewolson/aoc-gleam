import aoc/year2026/day06 as solution
import gleam/dict

const input =
  "7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
"

pub fn part1_test() {
  assert solution.part1(input) == 6
}

pub fn part2_test() {
  let keys =
    dict.from_list([
      #(1, #(11, 20)),
      #(2, #(10, 22)),
      #(3, #(12, 20)),
    ])
  assert solution.part2(input, keys, 7) == #(12, 22)
}
