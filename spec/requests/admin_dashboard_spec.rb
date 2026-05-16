require 'rails_helper'

RSpec.describe "Admin::Dashboard", type: :request do
  let(:admin) { create(:admin) }

  before { sign_in admin }

  describe "GET /admin/dashboard" do
    it "renders the admin dashboard" do
      get admin_dashboard_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Dashboard")
    end
  end
end
