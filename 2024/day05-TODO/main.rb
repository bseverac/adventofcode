#!/usr/bin/env ruby
# frozen_string_literal: true

all = File.read('data_exemple_1.txt', chomp: true)
rules, sequences = all.split("\n\n")

def valid_sequence?(sequence, rules)
  sequence.map.with_index do |item, index|
    sequence[0...index].all? { |i| !rules[i].include?(sequence[index]) }
  end.all?
end


rules = rules.lines(chomp: true).inject(Hash.new([])) do |acc, line|
  first, second = line.split('|')
  acc[second] += [first]
  acc
end

sequences = sequences.lines(chomp: true).map { |line| line.split(',') }
sequences.sum do |sequence|
  puts sequence.inspect
  puts valid_sequence?(sequence, rules)
  valid_sequence?(sequence, rules) ? 1 : 0
end
