#!/usr/bin/env ruby
# frozen_string_literal: true

grid = File.readlines('data_1.txt', chomp: true).map(&:chars)
word = 'XMAS'.chars
directions = [-1, 0, 1].product([-1, 0, 1]).reject { |dr, dc| dr.zero? && dc.zero? }

count = grid.each_index.sum do |row|
  grid[row].each_index.sum do |col|
    directions.count do |dr, dc|
      word.each_with_index.all? do |letter, offset|
        next_row = row + dr * offset
        next_col = col + dc * offset

        next_row.between?(0, grid.length - 1) &&
          next_col.between?(0, grid[next_row].length - 1) &&
          grid[next_row][next_col] == letter
      end
    end
  end
end

puts count

part_two = (1...(grid.length - 1)).sum do |row|
  (1...(grid[row].length - 1)).count do |col|
    next false unless grid[row][col] == 'A'

    [grid[row - 1][col - 1], grid[row + 1][col + 1]].sort == %w[M S] &&
      [grid[row - 1][col + 1], grid[row + 1][col - 1]].sort == %w[M S]
  end
end

puts part_two
