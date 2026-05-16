require 'rails_helper'

RSpec.describe "Users::Pets", type: :request do
  let(:user) { create(:user) }
  let(:animal_type) { create(:animal_type) }
  let(:breed) { create(:breed, animal_type: animal_type) }

  before { sign_in user }

  describe "GET /users/pets" do
    it "lists user pets" do
      get users_pets_path
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Mis Mascotas")
    end
  end

  describe "GET /users/pets/new" do
    it "renders the new pet form" do
      get new_users_pet_path
      expect(response).to have_http_status(:ok)
    end
  end

  describe "POST /users/pets" do
    it "creates a new pet" do
      post users_pets_path, params: { pet: { name: "Buddy", birth_date: 2.years.ago, animal_type_id: animal_type.id, breed_id: breed.id } }
      expect(response).to redirect_to(users_pet_path(Pet.last))
      expect(Pet.last.name).to eq("Buddy")
    end
  end
end
