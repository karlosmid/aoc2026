defmodule FileHelper do
  def stream_file_lines(path) do
    File.stream!(path)
  end
end
