#!/usr/bin/env ruby
# frozen_string_literal: true

# Capture clean, readable Markdown for each post before Jekyll renders it to HTML,
# exposing it as post.llm_markdown for /llms-full.txt.

require 'cgi'

module LlmMarkdownFormatter
  HTML_TAG_NAMES = %w[
    a article aside audio b blockquote br code details div em figcaption figure
    footer h1 h2 h3 h4 h5 h6 header hr i iframe img li main mark nav ol p path
    picture pre script section small source span strong style sub summary sup
    svg table tbody td th thead tr u ul video
  ].join('|').freeze

  HTML_TAG_PATTERN = %r{</?(?:#{HTML_TAG_NAMES})\b[^>]*>}mi
  CODE_FENCE_OPEN = /\A[ \t]*(`{3,}|~{3,})/

  module_function

  def format(raw_content)
    text = raw_content.to_s.dup.force_encoding(Encoding::UTF_8).scrub
    text.gsub!(/\r\n?/, "\n")
    text.gsub!("\u00a0", ' ')

    segments = split_code_fences(text)
    cleaned_segments = segments.map do |segment|
      if segment[:type] == :code
        segment
      else
        { type: :prose, text: clean_prose(segment[:text]) }
      end
    end

    min_heading_level = find_min_heading_level(cleaned_segments)
    shift = min_heading_level ? [4 - min_heading_level, 0].max : 0

    output = cleaned_segments.map do |segment|
      if segment[:type] == :code
        segment[:text]
      else
        demote_headings(segment[:text], shift)
      end
    end.join

    output.strip
  end

  def split_code_fences(text)
    segments = []
    current_type = :prose
    current_lines = []
    fence_char = nil
    fence_len = 0

    text.each_line do |line|
      if current_type == :prose
        if (match = line.match(CODE_FENCE_OPEN))
          unless current_lines.empty?
            segments << { type: :prose, text: current_lines.join }
            current_lines = []
          end
          current_type = :code
          fence = match[1]
          fence_char = fence[0]
          fence_len = fence.length
          current_lines << line
        else
          current_lines << line
        end
      else
        current_lines << line
        if line.match?(/\A[ \t]*#{Regexp.escape(fence_char)}{#{fence_len},}[ \t]*\n?\z/)
          segments << { type: :code, text: current_lines.join }
          current_lines = []
          current_type = :prose
          fence_char = nil
          fence_len = 0
        end
      end
    end

    segments << { type: current_type, text: current_lines.join } unless current_lines.empty?
    segments
  end

  def clean_prose(prose)
    # Protect inline code spans so tags or entities inside backticks remain untouched.
    inline_codes = []
    text = prose.gsub(/(`+)([^\n]+?)\1/) do |match|
      token = "\u0000INLINECODE#{inline_codes.length}\u0000"
      inline_codes << match
      token
    end

    # Remove style/script blocks and HTML comments.
    text.gsub!(%r{<style\b[^>]*>.*?</style>}mi, '')
    text.gsub!(%r{<script\b[^>]*>.*?</script>}mi, '')
    text.gsub!(/<!--.*?-->/m, '')

    # Convert custom .ai-picks cards to Markdown bullets.
    text = convert_ai_picks(text)

    # Remove Kramdown inline/block attribute lists ({: ... }).
    text.gsub!(/\{:[ \t]*[^}\n]+\}/, '')

    # Replace Markdown and HTML images with clean alt-text placeholders when alt text is present.
    text.gsub!(/!\[([^\]]*)\]\([^)\n]+\)/) do
      alt = Regexp.last_match(1).strip
      alt.empty? ? '' : "[Image: #{alt}]"
    end
    text.gsub!(/<img\b[^>]*>/mi) do |tag|
      alt = tag[/\balt=["']([^"']*)["']/i, 1].to_s.strip
      alt.empty? ? '' : "[Image: #{alt}]"
    end

    # Convert any raw HTML links to Markdown links and <br> tags to newlines.
    text.gsub!(%r{<a\b[^>]*\bhref=["']([^"']+)["'][^>]*>(.*?)</a>}mi) do
      href = Regexp.last_match(1).strip
      label = strip_inline_html(Regexp.last_match(2))
      label.empty? ? href : "[#{label}](#{href})"
    end
    text.gsub!(%r{<br\s*/?>}i, "\n")

    # Strip remaining raw HTML tags.
    text.gsub!(HTML_TAG_PATTERN, '')

    # Unescape HTML entities and remove non-breaking spaces.
    text.gsub!(/&nbsp;/i, ' ')
    text = CGI.unescapeHTML(text)
    text.gsub!("\u00a0", ' ')

    # Restore protected inline code spans.
    inline_codes.each_with_index do |code, idx|
      text.sub!("\u0000INLINECODE#{idx}\u0000") { code }
    end

    # Normalize blank lines.
    text.gsub!(/^[ \t]+$/, '')
    text.gsub!(/\n{3,}/, "\n\n")
    text
  end

  def convert_ai_picks(text)
    converted = text.gsub(%r{<div\b[^>]*\bclass=["'][^"']*\bai-pick\b[^"']*["'][^>]*>(.*?)</div>}mi) do
      inner = Regexp.last_match(1)
      task = extract_html_text(inner, %r{<span\b[^>]*\bclass=["'][^"']*\bai-pick__task\b[^"']*["'][^>]*>(.*?)</span>}mi)
      pick = extract_html_text(inner, %r{<strong\b[^>]*>(.*?)</strong>}mi)
      note = extract_html_text(inner, %r{<span\b[^>]*\bclass=["'][^"']*\bai-pick__note\b[^"']*["'][^>]*>(.*?)</span>}mi)

      if task && pick
        bullet = "- **#{task}:** #{pick}"
        bullet = "#{bullet} — #{note}" if note && !note.empty?
        bullet
      else
        fallback = strip_inline_html(inner)
        fallback.empty? ? '' : "- #{fallback}"
      end
    end

    converted.gsub(%r{<div\b[^>]*\bclass=["'][^"']*\bai-picks\b[^"']*["'][^>]*>(.*?)</div>}mi) do
      lines = Regexp.last_match(1).lines.map(&:strip).reject(&:empty?)
      "\n#{lines.join("\n")}\n"
    end
  end

  def extract_html_text(html, pattern)
    match = html.match(pattern)
    return nil unless match

    value = strip_inline_html(match[1])
    value.empty? ? nil : value
  end

  def strip_inline_html(html)
    cleaned = html.gsub(HTML_TAG_PATTERN, '')
    cleaned.gsub!(/&nbsp;/i, ' ')
    cleaned = CGI.unescapeHTML(cleaned)
    cleaned.gsub!("\u00a0", ' ')
    cleaned.gsub(/\s+/, ' ').strip
  end

  def find_min_heading_level(segments)
    min_level = nil
    segments.each do |segment|
      next unless segment[:type] == :prose

      segment[:text].each_line do |line|
        next unless (match = line.match(/\A(\#{1,6})[ \t]+\S/))

        level = match[1].length
        min_level = level if min_level.nil? || level < min_level
      end
    end
    min_level
  end

  def demote_headings(text, shift)
    return text if shift <= 0

    text.gsub(/^(\#{1,6})([ \t]+\S)/) do
      hashes = Regexp.last_match(1)
      rest = Regexp.last_match(2)
      new_level = [hashes.length + shift, 6].min
      "#{'#' * new_level}#{rest}"
    end
  end
end

Jekyll::Hooks.register :site, :post_read do |site|
  site.posts.docs.each do |post|
    post.data['llm_markdown'] = LlmMarkdownFormatter.format(post.content)
  end
end
