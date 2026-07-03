# frozen_string_literal: true

module AcmeWidgetBasket
  module Offers
    class BuyOneGetSecondHalfPrice
      def initialize(product_code:)
        @product_code = product_code
      end

      def apply(items)
        matching = items.select { |item| item.code == @product_code }
        return Money.zero if matching.empty?

        price = matching.first.price
        count = matching.size
        half_price = Money.new(price.cents / 2)

        full_count = (count + 1) / 2
        half_count = count / 2

        (price * full_count) + (half_price * half_count) - (price * count)
      end
    end
  end
end
