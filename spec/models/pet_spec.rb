require 'rails_helper'

RSpec.describe Pet, type: :model do
  describe 'associations' do
    it { should belong_to(:user) }
    it { should belong_to(:animal_type) }
    it { should belong_to(:breed) }
    it { should have_many(:pet_vaccines).dependent(:destroy) }
    it { should have_many(:pet_photos).dependent(:destroy) }
  end

  describe 'validations' do
    it { should validate_presence_of(:name) }
    it { should validate_presence_of(:birth_date) }
  end
end
