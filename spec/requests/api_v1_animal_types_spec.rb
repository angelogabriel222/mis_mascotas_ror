require 'rails_helper'

RSpec.describe "Api::V1::AnimalTypes", type: :request do
  let(:user) { create(:user) }
  let(:animal_type) { create(:animal_type) }

  before { sign_in user }

  describe "GET /api/v1/animal_types/:id/breeds" do
    it "returns breeds for an animal type" do
      create(:breed, animal_type: animal_type)
      get breeds_api_v1_animal_type_path(animal_type)
      expect(response).to have_http_status(:ok)
      expect(JSON.parse(response.body)).to be_an(Array)
    end
  end
end
