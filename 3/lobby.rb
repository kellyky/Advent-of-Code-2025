class Lobby

  # i.e. 'banks' of batteries
  def self.total(banks)
    banks.sum { |bank| new(bank).max_joltage }
  end

  private

  attr_accessor :bank,
                :first_fodder,
                :index_first_digit,
                :last_fodder

  def initialize(bank)
    self.bank = bank.chars
  end

  def first_fodder
    bank.slice(0...-1).map &:to_i
  end

  def first
    first_fodder.max.to_s
  end

  def first_index
    bank.index(first)
  end

  def last_fodder
    bank.slice((first_index + 1)..).map &:to_i
  end

  def last
    last_fodder.max.to_s
  end

  public

  def max_joltage
    (first + last).to_i
  end
end
