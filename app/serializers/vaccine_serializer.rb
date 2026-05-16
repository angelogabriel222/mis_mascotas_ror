class VaccineSerializer
  include JSONAPI::Serializer

  attributes :name, :description, :recommended_age_months, :created_at

  belongs_to :animal_type
end
