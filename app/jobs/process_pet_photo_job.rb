class ProcessPetPhotoJob < ApplicationJob
  queue_as :default

  def perform(pet_photo_id)
    pet_photo = PetPhoto.find_by(id: pet_photo_id)
    return unless pet_photo&.image&.attached?

    # Process image variants in background
    pet_photo.image.variant(resize_to_fill: [ 200, 200 ]).processed
    pet_photo.image.variant(resize_to_fill: [ 400, 400 ]).processed
    pet_photo.image.variant(resize_to_fill: [ 800, 800 ]).processed
  rescue StandardError => e
    Rails.logger.error "Error processing photo #{pet_photo_id}: #{e.message}"
  end
end
