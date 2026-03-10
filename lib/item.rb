class Item
  attr_reader :quantity, :name, :unit_price

  def initialize(quantity:, name:, unit_price:, foreign: false)
    @quantity = quantity
    @name = name
    @unit_price = unit_price
    @foreign = foreign
  end

  def foreign?
    @foreign
  end

  def shelf_price
    (quantity * unit_price).round(2)
  end
end
