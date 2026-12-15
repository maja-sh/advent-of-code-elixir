defmodule Aoc2026Test do
  use ExUnit.Case

  @moduletag timeout: :infinity

  defp load_input(input) do
    [:code.priv_dir(:aoc), "aoc2026", input]
      |> Path.join()
      |> File.read!()
  end

  test "day01" do
    input = load_input("day01.txt")
    assert Aoc2026.Day01.part_one(input) == 369234600 
    assert Aoc2026.Day01.part_two(input) == 449414595
  end

  test "day02" do
    input = load_input("day02.txt")
    assert Aoc2026.Day02.part_one(input) == 3228
    assert Aoc2026.Day02.part_two(input) == 5443
  end

  test "day03" do
    input = load_input("day03.txt")
    assert Aoc2026.Day03.part_one(input) == 357
    assert Aoc2026.Day03.part_two(input) == 1588
  end


end
