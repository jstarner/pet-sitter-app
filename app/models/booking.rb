class Booking < ApplicationRecord
  enum :animal_type, { dog: 0, cat: 1, pig: 2 }, validate: true

  validates :first_name, :last_name, :animal_name, :animal_type, :hours_requested, :service_date, presence: true
  validates :hours_requested, inclusion: { in: 2..8 }
  validates :total_price_cents, presence: true
  validate :service_date_not_in_the_past

  before_validation :set_total_price_cents

  private
    def set_total_price_cents
      return if animal_type.blank? || hours_requested.blank?

      self.total_price_cents = Pricing::BookingPriceCalculator.call(
        animal_type: animal_type,
        hours_requested: hours_requested
      )
    rescue ArgumentError
      nil
    end

    def service_date_not_in_the_past
      return if service_date.blank?
      return unless service_date < Date.current

      errors.add(:service_date, "must be today or in the future")
    end
end
