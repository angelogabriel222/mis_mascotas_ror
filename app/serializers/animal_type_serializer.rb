class AnimalTypeSerializer
  include JSONAPI::Serializer

  attributes :name, :icon
end
