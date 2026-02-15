require "rails_helper"

RSpec.describe Pricing::BookingPriceCalculator do
  describe ".call" do
    it "calculates cat pricing correctly" do
      total_cents = described_class.call(animal_type: "cat", hours_requested: 4)

      expect(total_cents).to eq(4000)
    end

    it "calculates dog pricing correctly" do
      total_cents = described_class.call(animal_type: "dog", hours_requested: 6)

      expect(total_cents).to eq(8000)
    end

    it "calculates pig pricing correctly" do
      total_cents = described_class.call(animal_type: "pig", hours_requested: 3)

      expect(total_cents).to eq(8000)
    end

    it "supports minimum and maximum booking hours" do
      minimum_total_cents = described_class.call(animal_type: "dog", hours_requested: 2)
      maximum_total_cents = described_class.call(animal_type: "dog", hours_requested: 8)

      expect(minimum_total_cents).to eq(4000)
      expect(maximum_total_cents).to eq(10000)
    end

    it "raises for unknown animal types" do
      expect {
        described_class.call(animal_type: "bird", hours_requested: 4)
      }.to raise_error(ArgumentError, /unknown animal type/)
    end
  end
end
