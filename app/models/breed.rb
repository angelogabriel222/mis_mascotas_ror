class Breed < ApplicationRecord
  belongs_to :animal_type
  has_many :pets, dependent: :nullify

  validates :name, presence: true
  validates :name, uniqueness: { scope: :animal_type_id }
end
