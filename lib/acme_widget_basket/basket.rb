# frozen_string_literal: true

module AcmeWidgetBasket
  class Basket
    def initialize(catalogue:, delivery_rules:, offers: [])
      @catalogue = catalogue
      @delivery_rules = delivery_rules
      @offers = offers
      @items = []
    end

    def add(product_code)
      @items << @catalogue.find!(product_code)
      self
    end

    def total
      return Money.zero.to_s if @items.empty?

      subtotal = @items.reduce(Money.zero) { |sum, item| sum + item.price }
      discount = @offers.reduce(Money.zero) { |sum, offer| sum + offer.apply(@items) }
      discounted_subtotal = subtotal + discount
      delivery = @delivery_rules.charge_for(discounted_subtotal)

      (discounted_subtotal + delivery).to_s
    end
  end
end
