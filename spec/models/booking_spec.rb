require "rails_helper"

RSpec.describe Booking, type: :model do
  subject(:booking) do
    described_class.new(
      first_name: "Jane",
      last_name: "Doe",
      animal_name: "Fido",
      animal_type: "dog",
      hours_requested: 4,
      service_date: Date.current
    )
  end

  it "is valid with required attributes" do
    expect(booking).to be_valid
  end

  it "requires all booking fields" do
    booking.first_name = nil
    booking.last_name = nil
    booking.animal_name = nil
    booking.animal_type = nil
    booking.hours_requested = nil
    booking.service_date = nil

    expect(booking).not_to be_valid
    expect(booking.errors[:first_name]).to include("can't be blank")
    expect(booking.errors[:last_name]).to include("can't be blank")
    expect(booking.errors[:animal_name]).to include("can't be blank")
    expect(booking.errors[:animal_type]).to include("can't be blank")
    expect(booking.errors[:hours_requested]).to include("can't be blank")
    expect(booking.errors[:service_date]).to include("can't be blank")
  end

  it "requires hours to be between 2 and 8" do
    booking.hours_requested = 1
    expect(booking).not_to be_valid
    expect(booking.errors[:hours_requested]).to include("is not included in the list")

    booking.hours_requested = 9
    expect(booking).not_to be_valid
    expect(booking.errors[:hours_requested]).to include("is not included in the list")
  end

  it "does not allow past service dates" do
    booking.service_date = Date.current - 1.day

    expect(booking).not_to be_valid
    expect(booking.errors[:service_date]).to include("must be today or in the future")
  end

  it "sets total_price_cents before validation" do
    booking.valid?

    expect(booking.total_price_cents).to eq(6000)
  end
end
