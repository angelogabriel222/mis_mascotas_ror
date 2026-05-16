require 'rails_helper'

RSpec.describe "Api::V1::Vaccines", type: :request do
  let(:user) { create(:user) }

  before { sign_in user }

  describe "GET /api/v1/vaccines" do
    it "returns vaccines as json" do
      get api_v1_vaccines_path
      expect(response).to have_http_status(:ok)
      expect(response.content_type).to eq("application/json; charset=utf-8")
    end
  end
end
