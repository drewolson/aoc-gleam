import aoc/year2026/day02

const input1 = "obbvb"

const input2 = "roygbv"

const input3 = "vbgyor"

const input4 = "vvvvvv"

pub fn part1_test() {
  assert day02.part1(input1) == 16
  assert day02.part1(input2) == 11
  assert day02.part1(input3) == 30
  assert day02.part1(input4) == 35
}

pub fn part2_test() {
  assert day02.part2("rybryb") == 32
  assert day02.part2("vrvbvg") == 33
  assert day02.part2("groovyyoyo") == 55
  assert day02.part2("roygbvroygbvroygbv") == 103
}
