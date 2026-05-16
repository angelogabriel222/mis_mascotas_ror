require 'rails_helper'

RSpec.describe Admin, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:first_name) }
    it { should validate_presence_of(:last_name) }
  end

  describe 'AASM' do
    it 'starts with active status' do
      admin = create(:admin)
      expect(admin).to be_active
    end
  end
end
