# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AcmeWidgetBasket::Basket do
  let(:basket) { AcmeWidgetBasket::Factory.build_basket }

  describe '#total' do
    it 'returns $0.00 for an empty basket' do
      expect(basket.total).to eq('$0.00')
    end

    context 'required examples' do
      it 'totals B01 and G01 at $37.85' do
        basket.add('B01').add('G01')
        expect(basket.total).to eq('$37.85')
      end

      it 'totals R01 and R01 at $54.37' do
        basket.add('R01').add('R01')
        expect(basket.total).to eq('$54.37')
      end

      it 'totals R01 and G01 at $60.85' do
        basket.add('R01').add('G01')
        expect(basket.total).to eq('$60.85')
      end

      it 'totals B01, B01, R01, R01, R01 at $98.27' do
        %w[B01 B01 R01 R01 R01].each { |code| basket.add(code) }
        expect(basket.total).to eq('$98.27')
      end
    end

    context 'unknown product codes' do
      it 'raises UnknownProductError' do
        expect { basket.add('X99') }.to raise_error(
          AcmeWidgetBasket::UnknownProductError,
          'Unknown product code: X99'
        )
      end
    end

    context 'delivery boundaries' do
      let(:boundary_catalogue) do
        AcmeWidgetBasket::Catalogue.new([
          AcmeWidgetBasket::Product.new(
            code: 'T50', name: 'Fifty Widget', price: AcmeWidgetBasket::Money.new(5000)
          ),
          AcmeWidgetBasket::Product.new(
            code: 'T90', name: 'Ninety Widget', price: AcmeWidgetBasket::Money.new(9000)
          )
        ])
      end

      let(:boundary_basket) do
        AcmeWidgetBasket::Basket.new(
          catalogue: boundary_catalogue,
          delivery_rules: AcmeWidgetBasket::Factory.default_delivery_rules,
          offers: []
        )
      end

      it 'uses $4.95 delivery just below $50 after offers' do
        basket.add('R01').add('R01')
        expect(basket.total).to eq('$54.37')
      end

      it 'uses $2.95 delivery at exactly $50 after offers' do
        boundary_basket.add('T50')
        expect(boundary_basket.total).to eq('$52.95')
      end

      it 'uses free delivery at exactly $90 after offers' do
        boundary_basket.add('T90')
        expect(boundary_basket.total).to eq('$90.00')
      end
    end

    context 'red widget offer behaviour' do
      it 'does not discount a single red widget' do
        basket.add('R01')
        expect(basket.total).to eq('$37.90')
      end

      it 'discounts two red widgets' do
        basket.add('R01').add('R01')
        expect(basket.total).to eq('$54.37')
      end

      it 'discounts one pair among three red widgets' do
        basket.add('R01').add('R01').add('R01')
        expect(basket.total).to eq('$85.32')
      end

      it 'discounts two pairs among four red widgets' do
        4.times { basket.add('R01') }
        expect(basket.total).to eq('$98.84')
      end

      it 'does not apply the offer to green or blue widgets' do
        basket.add('G01').add('G01')
        expect(basket.total).to eq('$54.85')
      end
    end
  end
end
