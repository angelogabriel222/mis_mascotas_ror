require 'rails_helper'

RSpec.describe "Backoffice::Residences", type: :request do
  let(:admin) { create(:admin) }

  before { sign_in admin }

  describe "GET /admin/residences" do
    it "lists residences" do
      get admin_residences_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Residencias")
    end
  end

  describe "GET /admin/residences/new" do
    it "renders the form" do
      get new_admin_residence_path
      expect(response).to have_http_status(:ok)
    end
  end
end
