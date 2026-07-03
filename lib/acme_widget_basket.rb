# frozen_string_literal: true

require_relative 'acme_widget_basket/errors'
require_relative 'acme_widget_basket/money'
require_relative 'acme_widget_basket/product'
require_relative 'acme_widget_basket/catalogue'
require_relative 'acme_widget_basket/delivery_rule'
require_relative 'acme_widget_basket/delivery_rules'
require_relative 'acme_widget_basket/offers/buy_one_get_second_half_price'
require_relative 'acme_widget_basket/basket'

module AcmeWidgetBasket
  module Factory
    module_function

    def default_catalogue
      Catalogue.new([
        Product.new(code: 'R01', name: 'Red Widget', price: Money.new(3295)),
        Product.new(code: 'G01', name: 'Green Widget', price: Money.new(2495)),
        Product.new(code: 'B01', name: 'Blue Widget', price: Money.new(795))
      ])
    end

    def default_delivery_rules
      DeliveryRules.new([
        DeliveryRule.new(max_subtotal_cents: 5000, charge: Money.new(495)),
        DeliveryRule.new(max_subtotal_cents: 9000, charge: Money.new(295))
      ])
    end

    def default_offers
      [
        Offers::BuyOneGetSecondHalfPrice.new(product_code: 'R01')
      ]
    end

    def build_basket
      Basket.new(
        catalogue: default_catalogue,
        delivery_rules: default_delivery_rules,
        offers: default_offers
      )
    end
  end
end
