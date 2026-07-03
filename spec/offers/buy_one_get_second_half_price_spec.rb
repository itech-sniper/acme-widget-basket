# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AcmeWidgetBasket::Offers::BuyOneGetSecondHalfPrice do
  let(:red_widget) do
    AcmeWidgetBasket::Product.new(
      code: 'R01',
      name: 'Red Widget',
      price: AcmeWidgetBasket::Money.new(3295)
    )
  end

  let(:green_widget) do
    AcmeWidgetBasket::Product.new(
      code: 'G01',
      name: 'Green Widget',
      price: AcmeWidgetBasket::Money.new(2495)
    )
  end

  let(:offer) { described_class.new(product_code: 'R01') }

  describe '#apply' do
    it 'returns no discount for a single matching product' do
      expect(offer.apply([red_widget]).cents).to eq(0)
    end

    it 'discounts the second red widget by half price rounded down' do
      discount = offer.apply([red_widget, red_widget])
      expect(discount.cents).to eq(-1648)
    end

    it 'applies one half-price discount for three red widgets' do
      items = [red_widget, red_widget, red_widget]
      discount = offer.apply(items)
      expect(discount.cents).to eq(-1648)
    end

    it 'applies two half-price discounts for four red widgets' do
      items = Array.new(4, red_widget)
      discount = offer.apply(items)
      expect(discount.cents).to eq(-3296)
    end

    it 'does not discount non-matching products' do
      items = [red_widget, green_widget, green_widget]
      discount = offer.apply(items)
      expect(discount.cents).to eq(0)
    end
  end
end
