class TrashCompactor
  def self.solve(rows)
    columns = rows.map(&:split).transpose
    columns.sum do |column|
      new(column).solve
    end
  end

  private

  attr_accessor :operator,
                :operators

  def initialize(column)
    self.operator   = column.pop.to_sym
    length          = column.max_by { |n| n.length }.length
    adjusted_column = column.map { |s| s.rjust(length, ' ') }
    adjusted_column = adjusted_column.map{ |s| s.split('') }

    binding.irb

    operator_data = column.map do |string|
      string.rjust(length, " ").split('')
    end

    self.operators = operator_data.transpose.map do |data|
      binding.irb if column.include? "328"
      data.join.to_i
    end

  end

  public

  def solve
    operators.reduce do |result, operand|
      result.send(operator, operand)
    end
  end

end
