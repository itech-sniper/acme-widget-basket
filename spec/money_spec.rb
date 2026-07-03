# frozen_string_literal: true

require 'spec_helper'

RSpec.describe AcmeWidgetBasket::Money do
  describe '#to_s' do
    it 'formats cents as a dollar string' do
      expect(described_class.new(3295).to_s).to eq('$32.95')
      expect(described_class.new(0).to_s).to eq('$0.00')
      expect(described_class.new(5437).to_s).to eq('$54.37')
    end
  end

  describe '#+' do
    it 'adds two money values' do
      result = described_class.new(100) + described_class.new(250)
      expect(result.cents).to eq(350)
    end
  end

  describe '.from_dollars' do
    it 'converts dollars to cents' do
      expect(described_class.from_dollars(32.95).cents).to eq(3295)
    end
  end

  describe '.zero' do
    it 'returns zero money' do
      expect(described_class.zero.cents).to eq(0)
    end
  end
end
