class PetVaccineSerializer
  include JSONAPI::Serializer

  attributes :administered_date, :next_dose_date, :veterinarian_name, :notes, :status, :created_at

  belongs_to :vaccine
end
