class CreateBreeds < ActiveRecord::Migration[8.1]
  def change
    create_table :breeds do |t|
      t.string :name
      t.references :animal_type, null: false, foreign_key: true
      t.text :description

      t.timestamps
    end
  end
end
