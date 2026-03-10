module TaxRule
  def apply_tax?(item)
    !exempt_keywords.any? { |keyword| item.name.include?(keyword) }
  end

  def tax_for_unit(item)
    return 0.0 unless apply_tax?(item)

    round_to_nearest_005(item.unit_price * rate / 100.0)
  end

  private

  def exempt_keywords
    []
  end

  def round_to_nearest_005(amount)
    (amount * 20).ceil / 20.0
  end
end
