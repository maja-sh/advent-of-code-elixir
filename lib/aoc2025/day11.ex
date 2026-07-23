defmodule Aoc2025.Day11 do

  defp parse(input) do
    input
      |> Util.string_split_lines()
      |> Enum.map(&String.split(&1, [":", " "], trim: true))
      |> Enum.reduce(%{}, fn config, map ->
        [machine | outputs] = config

        Map.put(map, machine, outputs)
      end)
  end

  defp traverse(config, at, visited \\ [])

  defp traverse(_config, "out", visited) do
    visited
      |> List.to_tuple()
  end

  defp traverse(config, at, visited) do
    config
      |> Map.get(at, [])
      |> Enum.map(&traverse(config, &1, [at | visited]))
      |> List.flatten()
  end

  def part_one(input) do
    input
      |> parse()
      |> traverse("you")
      |> Enum.count()
  end

  def part_two(input) do
    input
      |> parse()
      |> traverse("svr")
      |> Enum.map(&Tuple.to_list/1)
      |> Enum.filter(fn path -> Enum.member?(path, "dac") && Enum.member?(path, "fft") end)
      |> Enum.count()
  end

end
