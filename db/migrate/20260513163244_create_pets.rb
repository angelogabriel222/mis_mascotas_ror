class CreatePets < ActiveRecord::Migration[8.1]
  def change
    create_table :pets do |t|
      t.string :name
      t.date :birth_date
      t.decimal :weight
      t.string :color
      t.text :description
      t.references :user, null: false, foreign_key: true
      t.references :animal_type, null: false, foreign_key: true
      t.references :breed, null: false, foreign_key: true
      t.string :status

      t.timestamps
    end
  end
end
