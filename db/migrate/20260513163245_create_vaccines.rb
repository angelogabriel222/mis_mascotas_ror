class CreateVaccines < ActiveRecord::Migration[8.1]
  def change
    create_table :vaccines do |t|
      t.string :name
      t.text :description
      t.integer :recommended_age_months
      t.references :animal_type, null: false, foreign_key: true

      t.timestamps
    end
  end
end
