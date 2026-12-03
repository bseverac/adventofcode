#!/usr/bin/env ruby
# frozen_string_literal: true

values = File.readlines('data_1.txt').map(&:to_i)


puts values.tally.sort_by { |_, count| -count }.first(3).map(&:first).inject(:*)
puts values.tally.sort_by { |_, count| -count }.last(3).map(&:first).inject(:*)
