defmodule FileHelper do
  def stream_file_lines(path) do
    File.stream!(path)
  end

  def file_lines(path) do
    File.read!(path)
  end
end
