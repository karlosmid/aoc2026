defmodule FulminatingFarmland do

  @colors ["r", "o", "y", "g", "b", "v"]

  def solution(program) do
    instructions =
    String.split(program, "", trim: :true)
    waypoints =
      Stream.cycle(@colors)
      |> Enum.take(6 * length(instructions))

    Enum.reduce(instructions, [waypoints: waypoints, distance: 0, position: 0], fn instruction, [waypoints: path, distance: distance, position: position] ->
      distance(path, instruction, distance, position)
    end)
  end

  def rearrange(program) do
    program = String.split(program, "", trim: :true)
    {rs, rest} = find_color("r", program, [], [])
    {vs, rest} = find_color("v", rest, [], [])
    {bs, rest} = find_color("b", rest, [], [])
    {gs, rest} = find_color("g", rest, [], [])
    {ys, rest} = find_color("y", rest, [], [])
    {os, _rest} = find_color("o", rest, [], [])
    rs ++ vs ++ bs ++ gs ++ ys ++ os
    |> Enum.join()
  end

  defp distance([], _instruction, distance, position), do: [waypoints: [], distance: distance, position: position]
  defp distance([waypoint | waypoints], instruction, _distance, position) when instruction == waypoint and position != 0 do
    [waypoints: waypoints, distance: position, position: position + 1]
  end
  defp distance([_waypoint | waypoints], instruction, distance, position) do
    distance(waypoints, instruction, distance, position + 1)
  end

  defp find_color(_color, [], color_at_begining, no_color), do: {color_at_begining, Enum.reverse(no_color)}
  defp find_color(color, [first | rest], color_at_begining, no_color) do
    {color_at_begining, no_color} =
      if first == color do
        {[first | color_at_begining], no_color}
      else
        {color_at_begining, [first | no_color]}
      end
    find_color(color, rest, color_at_begining, no_color)
  end

end
