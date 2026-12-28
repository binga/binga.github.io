#!/usr/bin/env ruby
# frozen_string_literal: true

# Post-build validator for _site/llms-full.txt.
# Verifies preserved Markdown links, intact tables, untouched code fences,
# clean heading hierarchy, converted .ai-picks cards, and absence of raw HTML,
# Kramdown IALs, non-breaking spaces, and unescaped HTML entities.

require 'date'
require 'yaml'

llms_path = ARGV[0] || File.join('_site', 'llms-full.txt')
posts_dir = ARGV[1] || '_posts'

errors = []

unless File.file?(llms_path)
  warn "ERROR: #{llms_path} does not exist."
  exit 1
end

content = File.read(llms_path, encoding: 'UTF-8')
errors << "#{llms_path} is empty" if content.strip.empty?

# Helper to split text into :prose and :code segments and detect unclosed fences.
def split_segments(text)
  segments = []
  current_type = :prose
  current_lines = []
  fence_char = nil
  fence_len = 0

  text.each_line do |line|
    if current_type == :prose
      if (match = line.match(/\A[ \t]*(`{3,}|~{3,})/))
        segments << { type: :prose, text: current_lines.join } unless current_lines.empty?
        current_lines = [line]
        current_type = :code
        fence = match[1]
        fence_char = fence[0]
        fence_len = fence.length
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

  unclosed = (current_type == :code)
  segments << { type: current_type, text: current_lines.join } unless current_lines.empty?
  [segments, unclosed]
end

def count_valid_tables(prose)
  lines = prose.lines.map(&:rstrip)
  count = 0
  lines.each_with_index do |line, idx|
    next unless line.match?(/\A\|[\s:-]+\|(?:\s*[-:]+\s*\|)+\z/)
    next if idx.zero? || idx + 1 >= lines.length

    header = lines[idx - 1]
    first_row = lines[idx + 1]
    if header.match?(/\A\|.+\|\z/) && first_row.match?(/\A\|.+\|\z/)
      count += 1
    end
  end
  count
end

# 1. Required top-level sections.
['## Resume', '## Writing (Full Posts)', '## Curated Reading Recommendations'].each do |heading|
  errors << "Missing required section heading: #{heading}" unless content.include?(heading)
end

segments, unclosed_fence = split_segments(content)
errors << 'Unclosed fenced code block detected in llms-full.txt' if unclosed_fence

all_prose = segments.select { |s| s[:type] == :prose }.map { |s| s[:text] }.join
all_prose_no_inline_code = all_prose.gsub(/(`+)([^\n]+?)\1/, '')

# 2. Global hygiene checks.
nbsp_count = content.scan("\u00a0").length
errors << "Found #{nbsp_count} non-breaking space(s) (\\u00a0)" if nbsp_count.positive?

raw_tags = all_prose_no_inline_code.scan(/<\/?(?:div|span|style|script)\b[^>]*>/i)
errors << "Found #{raw_tags.length} raw HTML tag(s): #{raw_tags.uniq.first(5).join(', ')}" unless raw_tags.empty?

entities = all_prose_no_inline_code.scan(/&(?:amp|lt|gt|quot|apos|nbsp|#\d+|#x[0-9a-fA-F]+);/i)
errors << "Found #{entities.length} unescaped HTML entit(ies): #{entities.uniq.first(5).join(', ')}" unless entities.empty?

ials = all_prose_no_inline_code.scan(/\{:[ \t]*[^}\n]+\}/)
errors << "Found #{ials.length} Kramdown inline attribute list(s): #{ials.uniq.first(5).join(', ')}" unless ials.empty?

# 3. Validate Writing section against source posts.
writing_match = content.match(/^## Writing \(Full Posts\)\n(.*?)^## Curated Reading Recommendations/m)
if writing_match.nil?
  errors << 'Could not isolate Writing (Full Posts) section'
else
  writing = writing_match[1]
  writing_segments, = split_segments(writing)
  writing_prose = writing_segments.select { |s| s[:type] == :prose }.map { |s| s[:text] }.join

  # Headings inside Writing must be ### (post title) or ####..###### (demoted post headings).
  bad_headings = writing_prose.lines.grep(/\A\#{1,2}[ \t]+\S/)
  errors << "Found top-level #/## heading(s) inside Writing section: #{bad_headings.map(&:strip).join('; ')}" unless bad_headings.empty?

  # Inspect source posts in _posts/.
  expected_posts = 0
  expected_links = []
  expected_tables = 0
  expected_code_blocks = []
  ai_picks_posts = 0

  Dir.glob(File.join(posts_dir, '*.md')).sort.each do |post_path|
    raw = File.read(post_path, encoding: 'UTF-8')
    fm_match = raw.match(/\A---\s*\n(.*?)\n---\s*\n/m)
    if fm_match
      fm = YAML.safe_load(fm_match[1], permitted_classes: [Date, Time]) || {}
      next if fm['published'] == false
    end

    expected_posts += 1
    body = raw.sub(/\A---\s*\n.*?\n---\s*\n/m, '').gsub(/\r\n?/, "\n")
    post_segments, = split_segments(body)
    post_prose = post_segments.select { |s| s[:type] == :prose }.map { |s| s[:text] }.join

    expected_links.concat(post_prose.scan(/(?<!!)\[[^\]]+\]\((https?:\/\/[^)\s]+)\)/).flatten)
    expected_tables += count_valid_tables(post_prose)
    ai_picks_posts += 1 if post_prose.include?('class="ai-picks"')

    post_segments.select { |s| s[:type] == :code }.each do |code_seg|
      expected_code_blocks << { file: File.basename(post_path), text: code_seg[:text].strip }
    end
  end

  actual_posts = writing_prose.scan(/^### .+/).length
  if actual_posts < expected_posts
    errors << "Expected at least #{expected_posts} posts in Writing section, found #{actual_posts}"
  end

  actual_links = writing_prose.scan(/(?<!!)\[[^\]]+\]\((https?:\/\/[^)\s]+)\)/).flatten
  if actual_links.length < expected_links.length
    errors << "Expected at least #{expected_links.length} outbound Markdown links in Writing section, found #{actual_links.length}"
  end

  missing_urls = expected_links.uniq - actual_links.uniq
  unless missing_urls.empty?
    errors << "Missing #{missing_urls.length} outbound URL(s) in Writing section: #{missing_urls.first(5).join(', ')}"
  end

  actual_tables = count_valid_tables(writing_prose)
  if actual_tables < expected_tables
    errors << "Expected at least #{expected_tables} intact Markdown tables in Writing section, found #{actual_tables}"
  end

  expected_code_blocks.each do |cb|
    unless writing.include?(cb[:text])
      errors << "Fenced code block from #{cb[:file]} was altered or missing in llms-full.txt"
    end
  end

  if ai_picks_posts.positive?
    if writing_prose.include?('ai-picks') || writing_prose.include?('ai-pick__')
      errors << 'Found unconverted ai-picks markup in Writing section'
    end
    pick_bullets = writing_prose.scan(/^- \*\*Project planning:\*\* .+/).length
    if pick_bullets < ai_picks_posts
      errors << "Expected at least #{ai_picks_posts} converted ai-picks blocks, found #{pick_bullets}"
    end
  end

  # Validate format of any - Updated: lines.
  writing_prose.scan(/^- Updated:.*$/).each do |line|
    unless line.match?(/\A- Updated: \d{4}-\d{2}-\d{2}\z/)
      errors << "Malformed Updated metadata line: #{line.inspect}"
    end
  end

  if errors.empty?
    puts "llms-full.txt validation passed: #{actual_posts} posts, #{actual_links.length} outbound links, #{actual_tables} Markdown tables, #{expected_code_blocks.length} code fence(s), 0 raw HTML tags, 0 NBSPs, 0 HTML entities."
  end
end

unless errors.empty?
  warn "llms-full.txt validation FAILED (#{errors.length} issue(s)):"
  errors.each { |err| warn "  - #{err}" }
  exit 1
end
