class PetVaccine < ApplicationRecord
  include AASM

  belongs_to :pet
  belongs_to :vaccine

  aasm column: :status do
    state :pending, initial: true
    state :administered
    state :overdue

    event :administer do
      transitions from: :pending, to: :administered
    end

    event :mark_overdue do
      transitions from: :pending, to: :overdue
    end

    event :reset do
      transitions from: [ :administered, :overdue ], to: :pending
    end
  end

  validates :administered_date, presence: true, if: -> { administered? }
  validate :next_dose_after_administered

  scope :upcoming, -> { where("next_dose_date <= ?", 30.days.from_now).where.not(status: "administered") }
  scope :overdue, -> { where("next_dose_date < ?", Date.today).where.not(status: "administered") }

  private

  def next_dose_after_administered
    return unless next_dose_date && administered_date

    errors.add(:next_dose_date, "debe ser posterior a la fecha de administración") if next_dose_date <= administered_date
  end
end
