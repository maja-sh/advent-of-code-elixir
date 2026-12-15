defmodule Aoc2021Test do
  use ExUnit.Case

  @moduletag timeout: :infinity

  defp load_input(input) do
    [:code.priv_dir(:aoc), "aoc2021", input]
      |> Path.join()
      |> File.read!()
  end

  defp lines(input), do: String.split(input, ~r/\R/, trim: true)
  defp int_lines(input), do: lines(input) |> Enum.map(&String.to_integer/1)
  defp int_csv(input), do: input |> String.split(",", trim: true) |> Enum.map(&String.to_integer/1)
  defp int_grid(input, width) do
    input
      |> String.replace(~r/\R/, "")
      |> String.split("", trim: true)
      |> Enum.map(&String.to_integer/1)
      |> Enum.chunk_every(width)
  end

  test "day01" do
    input = load_input("day01.txt") |> int_lines()
    assert Aoc2021.Day01.part_one(input) == 1655
    assert Aoc2021.Day01.part_two(input) == 1683
  end

  test "day02" do
    input = load_input("day02.txt") |> lines()
    assert Aoc2021.Day02.part_one(input) == 1670340
    assert Aoc2021.Day02.part_two(input) == 1954293920
  end

  test "day03" do
    input = load_input("day03.txt") |> lines()
    assert Aoc2021.Day03.part_one(input) == 3633500
  end

  test "day04" do
    input = load_input("day04.txt") |> String.split("\r\n\r\n", trim: true)
    assert Aoc2021.Day04.part_one(input) == 44736
    assert Aoc2021.Day04.part_two(input) == 1827
  end

  test "day05" do
    input = load_input("day05.txt") |> lines()
    assert Aoc2021.Day05.part_one(input) == 4421
    assert Aoc2021.Day05.part_two(input) == 18674
  end

  test "day06" do
    input = load_input("day06.txt") |> int_csv()
    assert Aoc2021.Day06.part_one(input) == 380243
    assert Aoc2021.Day06.part_two(input) == 1708791884591
  end

  test "day07" do
    input = load_input("day07.txt") |> int_csv()
    assert Aoc2021.Day07.part_two(input) == 95519693
  end

  test "day08" do
    input = load_input("day08.txt") |> lines()
    assert Aoc2021.Day08.part_one(input) == 365
  end

  test "day09" do
    input = load_input("day09.txt") |> int_grid(100)
    assert Aoc2021.Day09.part_one(input) == 550
    assert Aoc2021.Day09.part_two(input) == 1100682
  end

  test "day10" do
    input = load_input("day10.txt") |> lines()
    assert Aoc2021.Day10.part_one(input) == 339537
    assert Aoc2021.Day10.part_two(input) == 2412013412
  end

  test "day11" do
    input = load_input("day11.txt") |> int_grid(10)
    assert Aoc2021.Day11.part_one(input) == 1599
    assert Aoc2021.Day11.part_two(input) == 418
  end

  test "day12" do
    input = load_input("day12.txt") |> lines()
    assert Aoc2021.Day12.part_one(input) == 5756
    assert Aoc2021.Day12.part_two(input) == 144603
  end

  test "day13" do
    input = load_input("day13.txt")
    assert Aoc2021.Day13.part_one(input) == 788
  end

end
