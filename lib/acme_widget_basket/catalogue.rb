# frozen_string_literal: true

module AcmeWidgetBasket
  class Catalogue
    def initialize(products)
      @products = products.each_with_object({}) do |product, index|
        index[product.code] = product
      end
    end

    def find!(code)
      @products.fetch(code) { raise UnknownProductError, code }
    end
  end
end
