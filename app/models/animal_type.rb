class AnimalType < ApplicationRecord
  has_many :breeds, dependent: :destroy
  has_many :pets, dependent: :nullify
  has_many :vaccines, dependent: :nullify

  validates :name, presence: true, uniqueness: true
end
