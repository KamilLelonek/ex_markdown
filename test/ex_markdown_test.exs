defmodule ExMarkdownTest do
  use ExUnit.Case, async: true

  describe "to_html/1" do
    test "empty input returns empty string" do
      assert "" = ExMarkdown.to_html("")
    end

    test "converts # to h1" do
      input = "# Title\nText"
      expected = "<h1>Title</h1>\nText"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "converts ###### to h6" do
      input = "###### Tiny\nText"
      expected = "<h6>Tiny</h6>\nText"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "converts **bold** to <b>bold</b>" do
      input = "**bold**\nText"
      expected = "<b>bold</b>\nText"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "converts *italic* to <i>italic</i>" do
      input = "*italic*\nText"
      expected = "<i>italic</i>\nText"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "converts ***both*** to <b><i>both</i></b>" do
      input = "***both***\nText"
      expected = "<b><i>both</i></b>\nText"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "converts [text](url) to <a href=\"url\">text</a>" do
      input = "[text](url)\nText"
      expected = "<a href=\"url\">text</a>\nText"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "converts fenced code block to <pre><code>...</code></pre>" do
      input = "```\nSome code\n````"
      expected = "<pre><code>Some code</code></pre>"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "unterminated fence closes at EOF" do
      input = "```\nSome code"
      expected = "<pre><code>Some code</code></pre>"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "plain text remains unchanged" do
      input = "Hello\nWorld"
      expected = "Hello\nWorld"

      assert ^expected = ExMarkdown.to_html(input)
    end

    test "mixed content preserves order" do
      input =
        [
          "Intro",
          "```",
          "code",
          "```",
          "# Title",
          "**b** and *i* and [x](y)"
        ]
        |> Enum.join("\n")

      expected =
        [
          "Intro",
          "<pre><code>code</code></pre>",
          "<h1>Title</h1>",
          "<b>b</b> and <i>i</i> and <a href=\"y\">x</a>"
        ]
        |> Enum.join("\n")

      assert ^expected = ExMarkdown.to_html(input)
    end
  end
end
