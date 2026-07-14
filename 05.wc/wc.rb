#!/usr/bin/env ruby
# frozen_string_literal: true

require 'optparse'

def main
  options = parse_options
  ARGV.empty? ? display_standard_input(options) : display_file_content(options)
end

def parse_options
  options = {}
  OptionParser.new do |op|
    op.on('-l') { options[:l] = true }
    op.on('-w') { options[:w] = true }
    op.on('-c') { options[:c] = true }
  end.parse!(ARGV)
  options
end

def display_standard_input(options)
  content = $stdin.read
  counts = count_content(content)
  counts_with_option = filter_counts(counts, options)
  formatted_counts = format_counts(counts_with_option)
  puts formatted_counts.join
end

def display_file_content(options)
  total_counts = {
    line: 0,
    word: 0,
    byte: 0
  }
  ARGV.each do |filename|
    content = File.read(filename)
    counts = count_content(content)
    add_total_counts(total_counts, counts)
    counts_with_option = filter_counts(counts, options)
    formatted_counts = format_counts(counts_with_option)
    puts "#{formatted_counts.join} #{filename}"
  rescue Errno::ENOENT => e
    puts e.message
  end
  return unless ARGV.size > 1

  total_counts_with_option = filter_counts(total_counts, options)
  formatted_total_counts = format_counts(total_counts_with_option)
  puts "#{formatted_total_counts.join} total"
end

def add_total_counts(total_counts, counts)
  total_counts[:line] += counts[:line]
  total_counts[:word] += counts[:word]
  total_counts[:byte] += counts[:byte]
end

def count_content(content)
  line_count = content.count("\n")
  word_count = content.split.size
  byte_count = content.bytesize
  { line: line_count, word: word_count, byte: byte_count }
end

def filter_counts(counts, options)
  return [counts[:line], counts[:word], counts[:byte]] if options.empty?

  counts_with_option = []
  counts_with_option << counts[:line] if options[:l]
  counts_with_option << counts[:word] if options[:w]
  counts_with_option << counts[:byte] if options[:c]
  counts_with_option
end

def format_counts(counts)
  counts.map do |count|
    count.to_s.rjust(8)
  end
end

main
