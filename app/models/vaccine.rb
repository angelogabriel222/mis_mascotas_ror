class Vaccine < ApplicationRecord
  belongs_to :animal_type, optional: true
  has_many :pet_vaccines, dependent: :destroy

  validates :name, presence: true
  validates :recommended_age_months, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
end
