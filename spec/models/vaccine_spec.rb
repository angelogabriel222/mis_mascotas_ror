require 'rails_helper'

RSpec.describe Vaccine, type: :model do
  describe 'associations' do
    it { should belong_to(:animal_type).optional }
    it { should have_many(:pet_vaccines).dependent(:destroy) }
  end

  describe 'validations' do
    it { should validate_presence_of(:name) }
  end
end
