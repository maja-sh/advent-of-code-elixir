defmodule Aoc2023Test do
  use ExUnit.Case

  @moduletag timeout: :infinity

  defp load_input(input) do
    [:code.priv_dir(:aoc), "aoc2023", input]
      |> Path.join()
      |> File.read!()
  end

  test "day01" do
    input = load_input("day01.txt")
    assert Aoc2023.Day01.part_one(input) == 56397
    assert Aoc2023.Day01.part_two(input) == 55701
  end

  test "day02" do
    input = load_input("day02.txt")
    assert Aoc2023.Day02.part_one(input) == 2085
    assert Aoc2023.Day02.part_two(input) == 79315
  end

  test "day03" do
    input = load_input("day03.txt")
    assert Aoc2023.Day03.part_one(input) == 557705
    assert Aoc2023.Day03.part_two(input) == 84266818
  end

  test "day04" do
    input = load_input("day04.txt")
    assert Aoc2023.Day04.part_one(input) == 25651
    assert Aoc2023.Day04.part_two(input) == 19499881
  end

  test "day05" do
    input = load_input("day05.txt")
    assert Aoc2023.Day05.part_one(input) == 403695602
  end

  test "day06" do
    input = load_input("day06.txt")
    assert Aoc2023.Day06.part_one(input) == 4568778
    assert Aoc2023.Day06.part_two(input) == 28973936
  end

  test "day07" do
    input = load_input("day07.txt")
    assert Aoc2023.Day07.part_one(input) == 246912307
    assert Aoc2023.Day07.part_two(input) == 246894760
  end

  test "day08" do
    input = load_input("day08.txt")
    assert Aoc2023.Day08.part_one(input) == 13301
    assert Aoc2023.Day08.part_two(input) == 7309459565207
  end

  test "day09" do
    input = load_input("day09.txt")
    assert Aoc2023.Day09.part_one(input) == 1877825184
    assert Aoc2023.Day09.part_two(input) == 1108
  end

  test "day10" do
    input = load_input("day10.txt")
    assert Aoc2023.Day10.part_one(input) == 6927
    assert Aoc2023.Day10.part_two(input) == 467
  end

  test "day11" do
    input = load_input("day11.txt")
    assert Aoc2023.Day11.part_one(input) == 9536038
    assert Aoc2023.Day11.part_two(input) == 447744640566
  end

  test "day12" do
    input = load_input("day12.txt")
    assert Aoc2023.Day12.part_one(input) == 7460
    assert Aoc2023.Day12.part_two(input) == 6720660274964
  end

  test "day13" do
    input = load_input("day13.txt")
    assert Aoc2023.Day13.part_one(input) == 37025
    assert Aoc2023.Day13.part_two(input) == 32854
  end

  test "day14" do
    input = load_input("day14.txt")
    assert Aoc2023.Day14.part_one(input) == 105208
    assert Aoc2023.Day14.part_two(input) == 102943
  end

  test "day15" do
    input = load_input("day15.txt")
    assert Aoc2023.Day15.part_one(input) == 516804
  end

end
