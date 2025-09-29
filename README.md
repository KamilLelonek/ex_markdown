# ExMarkdown

A lightweight Markdown to HTML converter library written in Elixir. This project provides a simple and efficient way to convert Markdown text into HTML format, supporting common Markdown features like headers, text formatting, links, and code blocks.

## Features

- **Headers**: Supports H1 through H6 headers using `#` syntax
- **Text Formatting**:
  - Bold text using `**text**`
  - Italic text using `*text*`
  - Combined bold and italic using `***text***`
- **Links**: Converts `[text](url)` to proper HTML anchor tags
- **Code Blocks**: Handles fenced code blocks using triple backticks (```)
- **Plain Text**: Preserves plain text as-is

## Use Cases

### Documentation Generation
Convert Markdown documentation files to HTML for web display:

```elixir
markdown_content = """
# API Documentation

This is the **main API** documentation.

## Getting Started

To use this API, you need to:

1. Register your application
2. Get an API key
3. Make your first request

For more information, visit our [documentation site](https://lelonek.me/).
"""

html_output = ExMarkdown.to_html(markdown_content)
```

### Blog Post Processing
Transform blog posts written in Markdown to HTML for publishing:

```elixir
blog_post = """
# My Amazing Blog Post

This is a blog post with **bold text** and *italic text*.

Here's some code:

```
def hello_world do
  IO.puts("Hello, World!")
end
```

Visit my [personal website](https://blog.lelonek.me/) for more posts!
"""

published_html = ExMarkdown.to_html(blog_post)
```

### Email Template Generation
Convert Markdown templates to HTML for email campaigns:

```elixir
email_template = """
# Welcome to Our Service!

Thank you for signing up. Here's what you can do next:

- **Complete your profile**
- *Browse our features*
- [Visit the help center](https://help.example.com)

Need assistance? Contact our [support team](mailto:support@example.com).
"""

email_html = ExMarkdown.to_html(email_template)
```

### Content Management Systems
Integrate into CMS applications to provide Markdown editing capabilities:

```elixir
defmodule MyCMS.Post do
  def render_markdown(markdown_content) do
    markdown_content
    |> ExMarkdown.to_html()
    |> Phoenix.HTML.raw()
  end
end
```

### Static Site Generation
Use as part of a static site generator to convert Markdown files to HTML:

```elixir
defmodule StaticSiteGenerator do
  def build_site(markdown_files) do
    Enum.map(markdown_files, fn file ->
      content = File.read!(file)
      html = ExMarkdown.to_html(content)
      # Save to output directory
    end)
  end
end
```

## Installation

This is a recruitment playground project. To use it:

### Setup

```bash
mix deps.get
```

### Build

```bash
mix compile
```

### Test

```bash
mix test
```

## Usage

The main function is `ExMarkdown.to_html/1` which takes a Markdown string and returns the corresponding HTML:

```elixir
iex> ExMarkdown.to_html("# Hello World")
"<h1>Hello World</h1>"

iex> ExMarkdown.to_html("**Bold** and *italic* text")
"<b>Bold</b> and <i>italic</i> text"

iex> ExMarkdown.to_html("[Google](https://google.com)")
"<a href=\"https://google.com\">Google</a>"
```

## Supported Markdown Syntax

| Markdown            | HTML Output                    |
| ------------------- | ------------------------------ |
| `# Header`          | `<h1>Header</h1>`              |
| `## Header`         | `<h2>Header</h2>`              |
| `###### Header`     | `<h6>Header</h6>`              |
| `**bold**`          | `<b>bold</b>`                  |
| `*italic*`          | `<i>italic</i>`                |
| `***bold italic***` | `<b><i>bold italic</i></b>`    |
| `[text](url)`       | `<a href="url">text</a>`       |
| ````code````        | `<pre><code>code</code></pre>` |

## Project Structure

This project is structured as a standard Elixir application:

- `lib/ex_markdown.ex` - Main module with the `to_html/1` function
- `test/ex_markdown_test.exs` - Comprehensive test suite
- `mix.exs` - Project configuration
