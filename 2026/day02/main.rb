#!/usr/bin/env ruby
# frozen_string_literal: true

WAYPOINTS = { "r" => 0, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5 }
COLOR_ORDER = %w[r v b g y o].freeze

#r → o : (1 - 0 - 1) % 6 + 1 = 1
#r → r : (0 - 0 - 1) % 6 + 1 = 6

def part1(program)
  (["r"] + program.chars).each_cons(2).sum do |from, to|
    (WAYPOINTS.fetch(to) - WAYPOINTS.fetch(from) - 1) % WAYPOINTS.length + 1
  end
end

def part2(program)
  part1(program.chars.sort_by { |color| COLOR_ORDER.index(color) }.join)
end

input = File.read(File.expand_path(ARGV.fetch(0, "data_1.txt"), __dir__)).strip

puts "Part 1: #{part1(input)}"
puts "Part 2: #{part2(input)}"
