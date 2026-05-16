class PetPhoto < ApplicationRecord
  belongs_to :pet
  has_one_attached :image

  validate :acceptable_image

  after_save :ensure_single_primary

  private

  def acceptable_image
    return unless image.attached?

    unless image.content_type.in?(%w[image/png image/jpg image/jpeg image/webp])
      errors.add(:image, "debe ser PNG, JPG, JPEG o WebP")
    end

    if image.byte_size > 5.megabytes
      errors.add(:image, "debe ser menor a 5 MB")
    end
  end

  def ensure_single_primary
    return unless is_primary?

    pet.pet_photos.where.not(id: id).update_all(is_primary: false)
  end
end
