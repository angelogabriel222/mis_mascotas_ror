class CreatePetVaccines < ActiveRecord::Migration[8.1]
  def change
    create_table :pet_vaccines do |t|
      t.references :pet, null: false, foreign_key: true
      t.references :vaccine, null: false, foreign_key: true
      t.date :administered_date
      t.date :next_dose_date
      t.string :veterinarian_name
      t.text :notes
      t.string :status

      t.timestamps
    end
  end
end
