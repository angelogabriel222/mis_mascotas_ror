require 'rails_helper'

RSpec.describe "Api::V1::Pets", type: :request do
  let(:user) { create(:user) }
  let(:pet) { create(:pet, user: user) }

  before { sign_in user }

  describe "GET /api/v1/pets" do
    it "returns pets as json" do
      get api_v1_pets_path
      expect(response).to have_http_status(:ok)
      expect(response.content_type).to eq("application/json; charset=utf-8")
    end
  end

  describe "GET /api/v1/pets/:id" do
    it "returns a pet as json" do
      get api_v1_pet_path(pet)
      expect(response).to have_http_status(:ok)
    end
  end
end
