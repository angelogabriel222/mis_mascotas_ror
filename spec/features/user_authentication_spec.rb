require 'rails_helper'

RSpec.feature "User Authentication", type: :feature do
  scenario "user signs up and logs in" do
    residence = create(:residence, name: "Casa")

    visit new_user_registration_path
    fill_in "Nombre", with: "Juan"
    fill_in "Apellido", with: "Pérez"
    fill_in "Email", with: "juan@example.com"
    select "Casa", from: "Tipo de Residencia"
    fill_in "Contraseña", with: "password123"
    fill_in "Confirmar Contraseña", with: "password123"
    click_button "Registrarse"

    expect(page).to have_content "Welcome"
  end
end
