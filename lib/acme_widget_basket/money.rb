# frozen_string_literal: true

module AcmeWidgetBasket
  class Money
    attr_reader :cents

    def initialize(cents)
      @cents = cents.to_i
    end

    def +(other)
      Money.new(cents + other.cents)
    end

    def -(other)
      Money.new(cents - other.cents)
    end

    def *(multiplier)
      Money.new(cents * multiplier)
    end

    def <=>(other)
      cents <=> other.cents
    end

    def to_s
      format('$%.2f', cents / 100.0)
    end

    def self.from_dollars(dollars)
      new((dollars * 100).round)
    end

    def self.zero
      new(0)
    end
  end
end
