#!/usr/bin/env ruby
# frozen_string_literal: true

instructions = File.read('data_1.txt')

def multiplication_pairs(instructions)
  instructions.scan(/mul\((\d{1,3}),(\d{1,3})\)/)
              .map { |left, right| [left.to_i, right.to_i] }
end

puts multiplication_pairs(instructions).sum { |left, right| left * right }

enabled_instructions = instructions.gsub(/don't\(\).*?(?:do\(\)|\z)/m, '')
puts multiplication_pairs(enabled_instructions).sum { |left, right| left * right }
