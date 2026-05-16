class PetSerializer
  include JSONAPI::Serializer

  attributes :name, :birth_date, :weight, :color, :description, :status, :created_at

  attribute :age do |pet|
    pet.age
  end

  belongs_to :animal_type
  belongs_to :breed
  has_many :pet_vaccines
  has_many :pet_photos
end
