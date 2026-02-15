class BookingsController < ApplicationController
  allow_unauthenticated_access only: %i[ new create ]

  def new
    @booking = Booking.new
  end

  def create
    @booking = Booking.new(booking_params)

    if @booking.save
      redirect_to new_booking_path, notice: "Booking submitted successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
    def booking_params
      params.expect(booking: %i[
        first_name
        last_name
        animal_name
        animal_type
        hours_requested
        service_date
      ])
    end
end
