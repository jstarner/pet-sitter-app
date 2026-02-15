require "rails_helper"

RSpec.describe "Admin bookings", type: :system do
  it "redirects to admin bookings after sign in" do
    user = User.create!(email_address: "admin@example.com", password: "password123", password_confirmation: "password123")

    sign_in_as(user)

    expect(page).to have_current_path(admin_bookings_path)
    expect(page).to have_content("All Bookings")
  end

  it "requires authentication for admin page" do
    visit admin_bookings_path

    expect(page).to have_current_path(new_session_path)
    expect(page).to have_content("Admin Sign In")
  end

  it "shows bookings for authenticated users" do
    user = User.create!(email_address: "admin@example.com", password: "password123", password_confirmation: "password123")
    Booking.create!(
      first_name: "Avery",
      last_name: "Mills",
      animal_name: "Fido",
      animal_type: :dog,
      hours_requested: 4,
      service_date: Date.current + 1.day
    )

    sign_in_as(user)
    visit admin_bookings_path

    expect(page).to have_content("All Bookings")
    expect(page).to have_content("Avery Mills")
    expect(page).to have_content("Fido")
    expect(page).to have_content("$60.00")
  end
end
