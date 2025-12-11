class Cafeteria

  def self.fresh_count(ingredients)
    pivot          = ingredients.index('')
    fresh_ranges   = Fresh.new(ingredients[0, pivot]).ranges
    ingredient_ids = Ingredients.new(ingredients[pivot + 1..]).ids

    ingredient_ids.sum do |ingredient|
      new(ingredient).fresh?(fresh_ranges) ? 1 : 0
    end

  end

  private

  attr_accessor :ingredient

  def initialize(ingredient)
    self.ingredient = ingredient
  end

  public

  def fresh?(fresh_ranges)
    fresh_ranges.any? { |fresh| fresh.include?(ingredient) }
  end

end

class Fresh

  attr_accessor :ranges

  def initialize(ids)
    self.ranges = ids.map do |id|
      range = id.split('-').map(&:to_i)
      range.first..range.last
    end
  end

end

class Ingredients

  attr_accessor :ids

  def initialize(ids)
    self.ids = ids.map(&:to_i)
  end

end
