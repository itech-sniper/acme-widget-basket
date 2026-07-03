# frozen_string_literal: true

module AcmeWidgetBasket
  class UnknownProductError < StandardError
    def initialize(code)
      super("Unknown product code: #{code}")
    end
  end
end
