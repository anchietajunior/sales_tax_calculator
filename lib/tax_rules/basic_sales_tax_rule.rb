require_relative "tax_rule"

class BasicSalesTaxRule
  include TaxRule

  EXEMPT_KEYWORDS = %w[book chocolate pill food].freeze

  def rate
    10
  end

  private

  def exempt_keywords
    EXEMPT_KEYWORDS
  end
end
