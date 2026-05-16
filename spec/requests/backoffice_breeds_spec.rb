require 'rails_helper'

RSpec.describe "Backoffice::Breeds", type: :request do
  let(:admin) { create(:admin) }

  before { sign_in admin }

  describe "GET /admin/breeds" do
    it "lists breeds" do
      get admin_breeds_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Razas")
    end
  end
end
