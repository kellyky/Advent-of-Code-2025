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
    self.operator = column.pop.to_sym
    self.operators = column.map &:to_i
  end

  public

  def solve
    operators.reduce do |result, operand|
      result.send(operator, operand)
    end
  end

end
