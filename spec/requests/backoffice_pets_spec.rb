require 'rails_helper'

RSpec.describe "Backoffice::Pets", type: :request do
  let(:admin) { create(:admin) }
  let(:user) { create(:user) }
  let(:pet) { create(:pet, user: user) }

  before { sign_in admin }

  describe "GET /admin/pets" do
    it "lists pets" do
      get admin_pets_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Mascotas")
    end
  end

  describe "GET /admin/pets/:id" do
    it "shows a pet" do
      get admin_pet_path(pet)
      expect(response).to have_http_status(:ok)
      expect(response.body).to include(pet.name)
    end
  end
end
