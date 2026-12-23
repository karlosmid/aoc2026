defmodule DustyShed do
  def example_01 do
    FileHelper.stream_file_lines("example_01.txt")
    |> three_frequencies(:desc)
  end

  def example_02 do
    FileHelper.stream_file_lines("example_01.txt")
    |> three_frequencies()
  end

  def solution_01 do
    FileHelper.stream_file_lines("data_01.txt")
    |> three_frequencies(:desc)
  end

  def solution_02 do
    FileHelper.stream_file_lines("data_01.txt")
    |> three_frequencies()
  end

  defp three_frequencies(stream_of_data, direction \\ :asc) do
    stream_of_data
    |> convert_elements_to_ints()
    |> int_frequencies()
    |> sort_by_freq(direction)
    |> first_three_freq()
    |> multiply_list_of_ints()
  end

  defp convert_elements_to_ints(stream_of_data) do
    Enum.map(stream_of_data, fn line -> elem(Integer.parse(line), 0) end)
  end

  defp int_frequencies(stream_of_ints) do
    Enum.frequencies(stream_of_ints)
  end

  defp sort_by_freq(int_frequencies, direction) do
    Enum.sort_by(int_frequencies, fn {_elem, freq} -> freq end, direction)
  end

  defp first_three_freq(sorted_int_frequencies) do
    sorted_int_frequencies
    |> Enum.take(3)
    |> Enum.map(fn {value, _freq} -> value end)
  end

  defp multiply_list_of_ints(list_of_ints) do
    Enum.reduce(list_of_ints, 1, fn number, total ->
      number * total
    end)
  end

end
