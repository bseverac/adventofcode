#!/usr/bin/env ruby
# frozen_string_literal: true

left, right = File.readlines('data_1.txt')
                  .map { |line| line.split.map(&:to_i) }
                  .transpose

left.sort!
right.sort!

puts left.zip(right).sum { |a, b| (a - b).abs } #765748

right_counts = right.tally

puts left.sum { |id| id * right_counts.fetch(id, 0) } #
