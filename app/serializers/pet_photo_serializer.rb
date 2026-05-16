class PetPhotoSerializer
  include JSONAPI::Serializer

  attributes :caption, :is_primary, :created_at

  attribute :image_url do |photo|
    photo.image.attached? ? Rails.application.routes.url_helpers.url_for(photo.image) : nil
  end
end
