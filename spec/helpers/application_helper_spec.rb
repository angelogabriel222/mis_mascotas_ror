require 'rails_helper'

RSpec.describe ApplicationHelper, type: :helper do
  describe "#aasm_state_badge" do
    it "returns a badge for active state" do
      expect(helper.aasm_state_badge("active")).to include("Active")
    end

    it "returns a badge for pending state" do
      expect(helper.aasm_state_badge("pending")).to include("Pending")
    end
  end

  describe "#custom_pagination" do
    it "returns pagination nav when multiple pages" do
      pagy = OpenStruct.new(page: 1, pages: 3, prev: nil, next: 2, count: 60)
      result = helper.custom_pagination(pagy)
      expect(result).to include("Siguiente")
    end

    it "returns nil when only one page" do
      pagy = OpenStruct.new(page: 1, pages: 1, prev: nil, next: nil, count: 5)
      result = helper.custom_pagination(pagy)
      expect(result).to be_nil
    end
  end
end
