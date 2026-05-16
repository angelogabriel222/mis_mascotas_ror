require 'rails_helper'

RSpec.describe "Backoffice::AnimalTypes", type: :request do
  let(:admin) { create(:admin) }

  before { sign_in admin }

  describe "GET /admin/animal_types" do
    it "lists animal types" do
      get admin_animal_types_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Tipos de Animal")
    end
  end
end
