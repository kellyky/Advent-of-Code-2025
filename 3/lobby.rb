class Lobby

  # part 1 uses 2 batteries from bank
  # part 2 uses 12 batteries from bank
  def self.total(banks, batteries = 2)
    banks.sum { |bank| new(bank).max_joltage(batteries) }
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

  # part 1 uses 2 batteries
  # part 2 uses 12 batteries
  def max_joltage(batteries = 2)
    # TODO: refactor from first/last hard-coding to dynamically acccept battery count
    (first + last).to_i
  end
end
