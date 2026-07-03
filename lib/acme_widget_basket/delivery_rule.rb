# frozen_string_literal: true

module AcmeWidgetBasket
  class DeliveryRule
    attr_reader :max_subtotal_cents, :charge

    def initialize(max_subtotal_cents:, charge:)
      @max_subtotal_cents = max_subtotal_cents
      @charge = charge
    end

    def applies_to?(subtotal)
      subtotal.cents < max_subtotal_cents
    end
  end
end
