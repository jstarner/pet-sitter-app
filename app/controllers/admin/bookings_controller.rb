class Admin::BookingsController < ApplicationController
  def index
    @bookings = Booking.order(created_at: :desc)
  end
end
