# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AcmeWidgetBasket::DeliveryRules do
  let(:rules) do
    described_class.new([
      AcmeWidgetBasket::DeliveryRule.new(
        max_subtotal_cents: 5000,
        charge: AcmeWidgetBasket::Money.new(495)
      ),
      AcmeWidgetBasket::DeliveryRule.new(
        max_subtotal_cents: 9000,
        charge: AcmeWidgetBasket::Money.new(295)
      )
    ])
  end

  describe '#charge_for' do
    it 'returns zero for an empty subtotal' do
      expect(rules.charge_for(AcmeWidgetBasket::Money.zero).to_s).to eq('$0.00')
    end

    it 'charges $4.95 when subtotal is under $50' do
      subtotal = AcmeWidgetBasket::Money.new(4999)
      expect(rules.charge_for(subtotal).to_s).to eq('$4.95')
    end

    it 'charges $2.95 when subtotal is $50 or more but under $90' do
      subtotal = AcmeWidgetBasket::Money.new(5000)
      expect(rules.charge_for(subtotal).to_s).to eq('$2.95')

      subtotal = AcmeWidgetBasket::Money.new(8999)
      expect(rules.charge_for(subtotal).to_s).to eq('$2.95')
    end

    it 'charges nothing when subtotal is $90 or more' do
      subtotal = AcmeWidgetBasket::Money.new(9000)
      expect(rules.charge_for(subtotal).to_s).to eq('$0.00')

      subtotal = AcmeWidgetBasket::Money.new(10_000)
      expect(rules.charge_for(subtotal).to_s).to eq('$0.00')
    end
  end
end
