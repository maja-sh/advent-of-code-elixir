defmodule Aoc2022Test do
  use ExUnit.Case

  @moduletag timeout: :infinity

  defp load_input(input) do
    [:code.priv_dir(:aoc), "aoc2022", input]
      |> Path.join()
      |> File.read!()
  end

  test "day01" do
    input = load_input("day01.txt")
    assert Aoc2022.Day01.part_one(input) == 66616
    assert Aoc2022.Day01.part_two(input) == 199172
  end

  test "day02" do
    input = load_input("day02.txt")
    assert Aoc2022.Day02.part_one(input) == 14264
    assert Aoc2022.Day02.part_two(input) == 12382
  end

  test "day03" do
    input = load_input("day03.txt")
    assert Aoc2022.Day03.part_one(input) == 8123
    assert Aoc2022.Day03.part_two(input) == 2620
  end

  test "day04" do
    input = load_input("day04.txt")
    assert Aoc2022.Day04.part_one(input) == 599
    assert Aoc2022.Day04.part_two(input) == 928
  end

  test "day05" do
    input = load_input("day05.txt")
    assert Aoc2022.Day05.part_one(input) == "FZCMJCRHZ"
    assert Aoc2022.Day05.part_two(input) == "JSDHQMZGF"
  end

  test "day06" do
    input = load_input("day06.txt")
    assert Aoc2022.Day06.part_one(input) == 1566
    assert Aoc2022.Day06.part_two(input) == 2265
  end

  test "day07" do
    input = load_input("day07.txt")
    assert Aoc2022.Day07.part_one(input) == 1611443
    assert Aoc2022.Day07.part_two(input) == 2086088
  end

  test "day08" do
    input = load_input("day08.txt")
    assert Aoc2022.Day08.part_one(input) == 1859
    assert Aoc2022.Day08.part_two(input) == 332640
  end

  test "day09" do
    input = load_input("day09.txt")
    assert Aoc2022.Day09.part_one(input) == 5513
    assert Aoc2022.Day09.part_two(input) == 2427
  end

  test "day10" do
    input = load_input("day10.txt")
    assert Aoc2022.Day10.part_one(input) == 15220

    output = [
      "###..####.####.####.#..#.###..####..##.#",
      "#..#.#.......#.#....#.#..#..#.#....#..#.",
      "#..#.###....#..###..##...###..###..#..#.",
      "###..#.....#...#....#.#..#..#.#....#####",
      "#.#..#....#....#....#.#..#..#.#....#..##",
      "#..#.#....####.####.#..#.###..#....#..#."
    ] |> Enum.join("\n")

    assert Aoc2022.Day10.part_two(input) == output
  end

  test "day11" do
    input = load_input("day11.txt")
    assert Aoc2022.Day11.part_one(input) == 182293
    assert Aoc2022.Day11.part_two(input) == 54832778815
  end

  test "day12" do
    input = load_input("day12.txt")
    assert Aoc2022.Day12.part_one(input) == 361
    assert Aoc2022.Day12.part_two(input) == 354
  end

end
