#!/usr/bin/env ruby
# frozen_string_literal: true

reports = File.readlines('data_1.txt')
                  .map { |line| line.split.map(&:to_i) }

def safe?(row)
  differences = row.each_cons(2).map { |a, b| b - a }
  differences.all? { |d| (1..3).cover?(d) } ||
    differences.all? { |d| (-3..-1).cover?(d) }
end

def safe_with_dampener?(report)
  safe?(report) ||
    report.each_index.any? do |index|
      candidate = report[0...index] + report[(index + 1)..]
      safe?(candidate)
    end
end

puts reports.count { |row| safe?(row) }
puts reports.count { |row| safe?(row) || safe_with_dampener?(row) }
