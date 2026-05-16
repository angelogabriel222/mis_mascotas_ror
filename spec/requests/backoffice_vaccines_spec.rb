require 'rails_helper'

RSpec.describe "Backoffice::Vaccines", type: :request do
  let(:admin) { create(:admin) }

  before { sign_in admin }

  describe "GET /admin/vaccines" do
    it "lists vaccines" do
      get admin_vaccines_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Vacunas")
    end
  end
end
