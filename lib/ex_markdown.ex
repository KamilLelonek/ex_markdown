defmodule ExMarkdown do
  @re_bold_italic ~r/\*\*\*(.+?)\*\*\*/
  @re_bold ~r/\*\*(.+?)\*\*/
  @re_italic ~r/\*(.+?)\*/
  @re_link ~r/\[([^\]]+)\]\(([^)]+)\)/

  @spec to_html(String.t()) :: String.t()
  def to_html(text) when is_binary(text) do
    text
    |> String.split("\n", trim: false)
    |> process_lines([], false, [])
    |> Enum.reverse()
    |> Enum.join("\n")
  end

  defp process_lines([], acc, false, _buffer), do: acc
  defp process_lines([], acc, true, buffer), do: code_block(buffer, acc)

  defp process_lines([line | rest], acc, false, buffer) do
    case backticks?(line) do
      true -> process_lines(rest, acc, true, [])
      false -> process_lines(rest, [convert_line(line) | acc], false, buffer)
    end
  end

  defp process_lines([line | rest], acc, true, buffer) do
    case backticks?(line) do
      true ->
        process_lines(rest, code_block(buffer, acc), false, [])

      false ->
        process_lines(rest, acc, true, [line | buffer])
    end
  end

  defp convert_line(<<"#", rest::binary>>) do
    rest
    |> count_hashes(1)
    |> wrap_header()
  end

  defp convert_line(line), do: apply_inline_formats(line)

  defp count_hashes(<<"#", rest::binary>>, acc)
       when acc < 6,
       do: count_hashes(rest, acc + 1)

  defp count_hashes(rest, acc), do: {acc, rest}

  defp wrap_header({level, text}),
    do: "<h#{level}>#{String.trim(text)}</h#{level}>"

  defp apply_inline_formats(line) do
    line
    |> String.replace(@re_bold_italic, "<b><i>\\1</i></b>")
    |> String.replace(@re_bold, "<b>\\1</b>")
    |> String.replace(@re_italic, "<i>\\1</i>")
    |> String.replace(@re_link, "<a href=\"\\2\">\\1</a>")
  end

  defp code_block(buffer, acc) do
    code = buffer |> Enum.reverse() |> Enum.join("\n")
    block = "<pre><code>#{code}</code></pre>"
    [block | acc]
  end

  defp backticks?(line), do: String.starts_with?(line, "```")
end
