require 'rails_helper'

RSpec.describe "Users::PetVaccines", type: :request do
  let(:user) { create(:user) }
  let(:pet) { create(:pet, user: user) }
  let(:vaccine) { create(:vaccine, animal_type: pet.animal_type) }

  before { sign_in user }

  describe "POST /users/pets/:pet_id/pet_vaccines" do
    it "creates a pet vaccine" do
      post users_pet_pet_vaccines_path(pet), params: { pet_vaccine: { vaccine_id: vaccine.id, administered_date: Date.today, next_dose_date: 1.year.from_now } }
      expect(response).to redirect_to(users_pet_path(pet))
    end
  end
end
