require 'rails_helper'

RSpec.describe "Backoffice::PetVaccines", type: :request do
  let(:admin) { create(:admin) }

  before { sign_in admin }

  describe "GET /admin/pet_vaccines" do
    it "lists pet vaccines" do
      get admin_pet_vaccines_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Registro de Vacunas")
    end
  end
end
