require 'rails_helper'

RSpec.feature "Admin Authentication", type: :feature do
  let!(:admin) { create(:admin, email: "admin@test.com", password: "password123") }

  scenario "admin logs in and visits dashboard" do
    visit new_admin_session_path
    fill_in "Email", with: "admin@test.com"
    fill_in "Password", with: "password123"
    click_button "Iniciar Sesión"

    visit admin_dashboard_path
    expect(page).to have_content "Dashboard"
  end
end
