class BreedSerializer
  include JSONAPI::Serializer

  attributes :name, :description

  belongs_to :animal_type
end
