require "rails_helper"

RSpec.describe "Booking form", type: :system do
  it "creates a booking from valid input" do
    visit root_path

    fill_in "First name", with: "Taylor"
    fill_in "Last name", with: "Smith"
    fill_in "Animal name", with: "Bacon"
    select "Pig", from: "Animal type"
    fill_in "Hours requested", with: 3
    fill_in "Service date", with: Date.current

    click_button "Create booking"

    expect(page).to have_content("Booking submitted successfully.")
    expect(Booking.count).to eq(1)

    booking = Booking.last
    expect(booking.first_name).to eq("Taylor")
    expect(booking.animal_type).to eq("pig")
    expect(booking.total_price_cents).to eq(8000)
  end

  it "shows validation errors for invalid input" do
    visit new_booking_path

    fill_in "First name", with: "Taylor"
    fill_in "Last name", with: "Smith"
    fill_in "Animal name", with: "Mittens"
    select "Cat", from: "Animal type"
    fill_in "Hours requested", with: 1
    fill_in "Service date", with: Date.current - 1.day

    click_button "Create booking"

    expect(page).to have_content("Please correct the highlighted fields.")
    expect(page).to have_content("Hours requested is not included in the list")
    expect(page).to have_content("Service date must be today or in the future")
  end
end
