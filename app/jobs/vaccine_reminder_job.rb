class VaccineReminderJob < ApplicationJob
  queue_as :default

  def perform
    upcoming_vaccines = PetVaccine.upcoming.where(status: "pending")

    upcoming_vaccines.each do |pet_vaccine|
      # Prepare structure for sending reminders
      # In production, this would send emails or push notifications
      Rails.logger.info "Vaccine reminder prepared for pet: #{pet_vaccine.pet.name}, vaccine: #{pet_vaccine.vaccine.name}"
    end
  end
end
