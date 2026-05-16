require 'rails_helper'

RSpec.describe User, type: :model do
  describe 'associations' do
    it { should belong_to(:residence).optional }
    it { should have_many(:pets).dependent(:destroy) }
  end

  describe 'validations' do
    it { should validate_presence_of(:first_name) }
    it { should validate_presence_of(:last_name) }
  end

  describe 'AASM' do
    it 'starts with active status' do
      user = create(:user)
      expect(user).to be_active
    end

    it 'can be deactivated' do
      user = create(:user)
      user.deactivate!
      expect(user).to be_inactive
    end
  end
end
