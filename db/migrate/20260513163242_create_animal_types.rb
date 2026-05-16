class CreateAnimalTypes < ActiveRecord::Migration[8.1]
  def change
    create_table :animal_types do |t|
      t.string :name
      t.string :icon

      t.timestamps
    end
  end
end
