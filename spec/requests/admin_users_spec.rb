require 'rails_helper'

RSpec.describe "Admin::Users", type: :request do
  let(:admin) { create(:admin) }

  before { sign_in admin }

  describe "GET /admin/users" do
    it "lists all users" do
      get admin_users_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Usuarios")
    end
  end
end
