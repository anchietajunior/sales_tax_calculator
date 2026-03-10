require_relative "tax_rules/basic_sales_tax_rule"
require_relative "tax_rules/import_duty_rule"

class Receipt
  TAX_RULES = [BasicSalesTaxRule.new, ImportDutyRule.new].freeze

  def initialize(items:)
    @items = items
  end

  def to_s
    lines = @items.map { |item| format_item(item) }
    lines << "Sales Taxes: #{"%.2f" % total_taxes}"
    lines << "Total: #{"%.2f" % total}"
    lines.join("\n")
  end

  private

  def tax_for(item)
    unit_tax = TAX_RULES.sum { |rule| rule.tax_for_unit(item) }
    (unit_tax * item.quantity).round(2)
  end

  def price_with_tax(item)
    (item.shelf_price + tax_for(item)).round(2)
  end

  def total_taxes
    @items.sum { |item| tax_for(item) }.round(2)
  end

  def total
    @items.sum { |item| price_with_tax(item) }.round(2)
  end

  def format_item(item)
    "#{item.quantity} #{item.name}: #{"%.2f" % price_with_tax(item)}"
  end
end
