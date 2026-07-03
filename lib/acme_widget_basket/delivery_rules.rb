# frozen_string_literal: true

module AcmeWidgetBasket
  class DeliveryRules
    def initialize(rules)
      @rules = rules.sort_by(&:max_subtotal_cents)
    end

    def charge_for(subtotal)
      return Money.zero if subtotal.cents.zero?

      rule = @rules.find { |r| r.applies_to?(subtotal) }
      rule ? rule.charge : Money.zero
    end
  end
end
