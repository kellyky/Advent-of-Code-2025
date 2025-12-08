class GiftShop
  class << self
    def sum(id_ranges)
      id_ranges.split(',').sum do |id_range|
        sum_invalid(id_range)
      end
    end

    def sum_invalid(id_range)
      new(id_range).sum_invalid
    end
  end

  private

  attr_accessor :smallest, :largest

  def initialize(id_range)
    self.smallest, self.largest = id_range.split('-').map(&:to_i)
  end

  # Part 1: i.e. Any number comprised only of a sequence that repeats twice
  def repeats_only?(number)
    return false unless number.length.even?

    length = number.length / 2
    parts = number.chars.each_slice(length).map do |part|
      part.join
    end

    parts.all? { |part| part == parts.first }
  end

  # Part 2: # an ID is invalid if it is made only of SOME sequence of digits repeated at least twice.
  def repeats?(number, length = number.length / 2)
    slice_size = length

    while slice_size > 0
      parts = number.chars.each_slice(slice_size).map { |part| part.join }

      return true if parts.all? { |part| part == parts.first }

      slice_size -= 1
    end

    false

  end

  public

  attr_reader :smallest, :largest

  def sum_invalid
    (smallest..largest).sum do |number|
      # Part 1 - invalid when only comprised of a sequence repeated twice
      # repeats_twice?(number.to_s) ? number.to_i : 0

      # Part 2 - invalid when comprised of any sequence repeated AT LEAST twice
      repeats?(number.to_s) ? number.to_i : 0
    end
  end
end

