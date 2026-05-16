require 'rails_helper'

RSpec.describe Breed, type: :model do
  describe 'associations' do
    it { should belong_to(:animal_type) }
    it { should have_many(:pets).dependent(:nullify) }
  end

  describe 'validations' do
    it { should validate_presence_of(:name) }
  end
end
