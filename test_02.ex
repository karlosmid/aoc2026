defmodule FulminatingFarmlandTest do
  def test_example_01 do
    [waypoints: _waypoints, distance: distance, position: _position] = FulminatingFarmland.solution("obbvb")
    distance == 16
  end

  def test_example_02 do
    [waypoints: _waypoints, distance: distance, position: _position] = FulminatingFarmland.solution("roygbv")
    distance == 11
  end

  def test_example_03 do
    [waypoints: _waypoints, distance: distance, position: _position] = FulminatingFarmland.solution("vbgyor")
    distance == 30
  end

  def test_example_04 do
    [waypoints: _waypoints, distance: distance, position: _position] = FulminatingFarmland.solution("vvvvvv")
    distance == 35
  end

  def test_solution_01 do
    program =
      FileHelper.file_lines("data_02.txt")
    [waypoints: _waypoints, distance: distance, position: _position] = FulminatingFarmland.solution(program)
    distance == 3690
  end

  def test_solution_02_example_01 do
    [waypoints: _waypoints, distance: distance, position: _position] =
    FulminatingFarmland.rearrange("rybryb")
    |> FulminatingFarmland.solution()
    distance == 32
  end

  def test_solution_02_example_02 do
    [waypoints: _waypoints, distance: distance, position: _position] =
    FulminatingFarmland.rearrange("vrvbvg")
    |> FulminatingFarmland.solution()
    distance == 33
  end

  def test_solution_02_example_03 do
    [waypoints: _waypoints, distance: distance, position: _position] =
    FulminatingFarmland.rearrange("groovyyoyo")
    |> FulminatingFarmland.solution()
    distance == 55
  end

  def test_solution_02_example_04 do
    [waypoints: _waypoints, distance: distance, position: _position] =
    FulminatingFarmland.rearrange("roygbvroygbvroygbv")
    |> FulminatingFarmland.solution()
    distance == 103
  end

  def test_solution_02 do
    program =
      FileHelper.file_lines("data_02.txt")
    [waypoints: _waypoints, distance: distance, position: _position] =
    FulminatingFarmland.rearrange(program)
    |> FulminatingFarmland.solution()
    distance == 6115
  end
end
