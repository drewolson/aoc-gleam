import aoc/year2026/day02

pub fn part1_test() {
  assert day02.part1("obbvb") == 16
  assert day02.part1("roygbv") == 11
  assert day02.part1("vbgyor") == 30
  assert day02.part1("vvvvvv") == 35
}

pub fn part2_test() {
  assert day02.part2("rybryb") == 32
  assert day02.part2("vrvbvg") == 33
  assert day02.part2("groovyyoyo") == 55
  assert day02.part2("roygbvroygbvroygbv") == 103
}
