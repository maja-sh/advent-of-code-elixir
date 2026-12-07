defmodule Aoc2026.Day02 do

  @waypoints %{
    "r" => "o",
    "o" => "y",
    "y" => "g",
    "g" => "b",
    "b" => "v",
    "v" => "r",
  }

  defp parse(program) do
    "r" <> program
      |> String.replace("\n", "")
      |> String.graphemes()
  end

  defp solve([f | p]), do: solve(f, p, 0)
  defp solve(_, [], d), do: d
  defp solve(c, [n | p], d), do: solve(n, p, d + dist(c, n))

  defp dist(f, t, d \\ 0)
  defp dist(f, t, d) when f == t and d != 0, do: d
  defp dist(f, t, d), do: dist(@waypoints[f], t, d + 1)

  defp furthest(pos, left) do
    left
      |> Map.reject(fn {_, n} -> n <= 0 end)
      |> Map.keys()
      |> Enum.max_by(&dist(pos, &1))
  end

  defp dist_maxx(program) do
    {prog, _, _} =
      Enum.reduce(program, {[], "r", Enum.frequencies(program)}, fn _, {prog, p, f} ->
        far = furthest(p, f)
        {[far | prog], far, Map.put(f, far, Map.get(f, far) - 1)}
      end)

    Enum.reverse(prog)
  end

  def part_one(input),
    do: input |> parse() |> solve()
  
  def part_two(input),
    do: input |> parse() |> dist_maxx() |> solve()

 
end
