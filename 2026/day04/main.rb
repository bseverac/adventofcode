#!/usr/bin/env ruby
# frozen_string_literal: true


barcodes = File.readlines('data_1.txt').map { |line| line.chomp.chars }

def match(slice, instructions)
  matched_instructions = instructions.dup

  slice.each_with_index do |color, index|
    instruction = matched_instructions[index]
    next if color == '?' || instruction == color
    return nil unless instruction == '?'

    matched_instructions[index] = color
  end

  matched_instructions
end

def printable?(barcode, i)
  instructions = barcode[0...i]
  barcode.each_slice(i) do |slice|
    instructions = match(slice, instructions)
    return false if instructions.nil?
  end
end

def cost(barcode)
  (1..barcode.size).each do |i|
    return i if printable?(barcode, i)
  end
end

puts(barcodes.sum do |barcode|
  cost(barcode)
end)


puts cost(barcodes.flatten)
