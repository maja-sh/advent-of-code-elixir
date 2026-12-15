defmodule Aoc2026.Day03 do

  defp num_squares(map, {x, y}) do 
    map
      |> Matrix.filter(fn _c, {xp, yp} -> yp > y and x == xp end)
      |> Enum.map(& {Matrix.get(map, &1), &1})
      |> Enum.filter(fn {c, _p} -> c == "#" end)
      |> Enum.map(&elem(&1, 1)) 
      |> Enum.map(&check?(map, {x, y}, &1))
      |> Enum.count(& &1 == true)
  end

  defp check?(map, {x, y}, {_fx, fy}) do
    [{x+(fy-y), y}, {x+(fy-y), y+(fy-y)}]
      |> Enum.map(&Matrix.get(map, &1))
      |> Enum.all?(& &1 == "#")
  end

  def part_one(input) do
    map = Matrix.from(input)

    Matrix.filter(map, & &1 == "#")
      |> Enum.map(&num_squares(map, &1))
      |> Enum.sum()
  end

  defp count_from(map, pos, pts) do
    pts
      |> Enum.reject(& &1 == pos)
      |> Enum.count(&square?(map, pos, &1))
  end

  defp square?(map, {ax, ay}, {bx, by}) do
    {dx, dy} = {bx-ax, by-ay}
    {px, py} = {-dy, dx}

    Matrix.get(map, {ax+px, ay+py}) == "#" and
      Matrix.get(map, {bx+px, by+py}) == "#"
  end

  def part_two(input) do
    map = Matrix.from(input)
    pts = Matrix.filter(map, & &1 == "#")

    pts
      |> Enum.map(&count_from(map, &1, pts))
      |> Enum.sum()
      |> div(4)
  end

end
