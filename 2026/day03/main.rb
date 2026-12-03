#!/usr/bin/env ruby
# frozen_string_literal: true

TREE = '#'

forest = File.readlines('data_1.txt').map { |line| line.chomp.chars }

def out_of_bounds?(forest, row, col, size)
  row < 0 || col < 0 || row + size >= forest.size || col + size >= forest[0].size
end

def line_square(forest, row, col, size)
  line = forest[row][col, size + 1]
  (1..size).each { |offset| line << forest[row + offset][col + size] }
  (size - 1).downto(0) { |offset| line << forest[row + size][col + offset] }
  (size - 1).downto(1) { |offset| line << forest[row + offset][col] }
  line
end

def square_on_line?(line, index, size)
  line[index] == TREE &&
    line[index + size] == TREE &&
    line[index + 2 * size] == TREE &&
    line[index + 3 * size] == TREE
end

def square?(forest, row, col, size)
  line = line_square(forest, row, col, size)
  square_on_line?(line, 0, size)
end

def count_rotated_squares(forest, row, col, size)
  line = line_square(forest, row, col, size)

  (0...size).count do |index|
    square_on_line?(line, index, size)
  end
end

number_of_square = 0
number_of_rotated_square = 0
forest.each_with_index do |row, r|
  row.each_with_index do |col, c|
    size = 1
    while !out_of_bounds?(forest, r, c, size)
      number_of_square += 1 if square?(forest, r, c, size)
      number_of_rotated_square += count_rotated_squares(forest, r, c, size)
      size += 1
    end
  end
end

puts "Total number of squares: #{number_of_square}"
puts "Total number of rotated squares: #{number_of_rotated_square}"
