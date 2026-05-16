require 'rails_helper'

RSpec.describe VaccineReminderJob, type: :job do
  describe "#perform" do
    it "runs without errors" do
      expect { VaccineReminderJob.perform_now }.not_to raise_error
    end
  end
end
