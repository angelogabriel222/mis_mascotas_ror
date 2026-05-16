require 'rails_helper'

RSpec.describe "Users::Dashboard", type: :request do
  let(:user) { create(:user) }

  before { sign_in user }

  describe "GET /dashboard" do
    it "renders the dashboard" do
      get user_dashboard_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Dashboard")
    end
  end
end
