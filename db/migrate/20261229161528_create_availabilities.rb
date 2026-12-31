class CreateAvailabilities < ActiveRecord::Migration[8.1]
  def change
    create_table :availabilities do |t|
      t.references :professional, null: false, foreign_key: { to_table: :users }
      t.integer :weekday
      t.date :date
      t.time :start_time, null: false
      t.time :end_time, null: false
      t.boolean :recurring, default: true, null: false

      t.timestamps
      t.check_constraint "(weekday IS NOT NULL) OR (date IS NOT NULL)",
                         name: "availability_weekday_or_date"
    end
  end
end
