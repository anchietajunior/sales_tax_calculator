require_relative "tax_rule"

class ImportDutyRule
  include TaxRule

  def apply_tax?(item)
    item.foreign?
  end

  def rate
    5
  end
end
