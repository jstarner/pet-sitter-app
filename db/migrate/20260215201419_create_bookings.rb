class CreateBookings < ActiveRecord::Migration[8.1]
  def change
    create_table :bookings do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :animal_name, null: false
      t.integer :animal_type, null: false
      t.integer :hours_requested, null: false
      t.date :service_date, null: false
      t.integer :total_price_cents, null: false

      t.timestamps
    end

    add_index :bookings, :service_date
  end
end
