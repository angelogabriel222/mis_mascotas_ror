require 'rails_helper'

RSpec.describe PetSerializer do
  let(:user) { create(:user) }
  let(:pet) { create(:pet, user: user) }

  it "serializes a pet" do
    serializer = PetSerializer.new(pet)
    hash = serializer.serializable_hash
    expect(hash[:data][:attributes]).to have_key(:name)
  end
end
