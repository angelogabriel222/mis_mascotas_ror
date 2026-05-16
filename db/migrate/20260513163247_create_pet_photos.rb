class CreatePetPhotos < ActiveRecord::Migration[8.1]
  def change
    create_table :pet_photos do |t|
      t.references :pet, null: false, foreign_key: true
      t.string :caption
      t.boolean :is_primary

      t.timestamps
    end
  end
end
