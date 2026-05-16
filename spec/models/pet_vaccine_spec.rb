require 'rails_helper'

RSpec.describe PetVaccine, type: :model do
  describe 'associations' do
    it { should belong_to(:pet) }
    it { should belong_to(:vaccine) }
  end

  describe 'AASM' do
    it 'starts with pending status' do
      pv = create(:pet_vaccine)
      expect(pv).to be_pending
    end
  end
end
