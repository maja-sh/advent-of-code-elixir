defmodule Aoc2026.Day01 do

  def solve(input, dir) do
    input
      |> Util.string_split_lines()
      |> Util.list_int_parse()
      |> Enum.frequencies()
      |> Enum.to_list()
      |> Enum.sort_by(&elem(&1, 1), dir)
      |> Enum.take(3)
      |> Enum.map(fn {n, _} -> n end)
      |> Enum.product()
  end

  def part_one(input), do: solve(input, :desc)
  def part_two(input), do: solve(input, :asc)

end
