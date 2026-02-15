module Pricing
  class BookingPriceCalculator
    BASE_CHARGE_CENTS = 2000
    HOURLY_CHARGE_CENTS = {
      "dog" => 1000,
      "cat" => 500,
      "pig" => 2000
    }.freeze

    def self.call(animal_type:, hours_requested:)
      new(animal_type:, hours_requested:).call
    end

    def initialize(animal_type:, hours_requested:)
      @animal_type = animal_type.to_s
      @hours_requested = Integer(hours_requested)
    end

    def call
      rate = HOURLY_CHARGE_CENTS.fetch(@animal_type) do
        raise ArgumentError, "unknown animal type: #{@animal_type}"
      end

      raise ArgumentError, "hours_requested must be positive" if @hours_requested < 1

      BASE_CHARGE_CENTS + (rate * @hours_requested)
    end
  end
end
