require 'rails_helper'

RSpec.describe ProcessPetPhotoJob, type: :job do
  let(:pet) { create(:pet) }
  let(:pet_photo) { create(:pet_photo, pet: pet) }

  describe "#perform" do
    it "processes the photo" do
      expect { ProcessPetPhotoJob.perform_now(pet_photo.id) }.not_to raise_error
    end
  end
end
