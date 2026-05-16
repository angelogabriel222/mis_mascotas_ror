class Admin < ApplicationRecord
  include AASM

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :trackable

  aasm column: :status do
    state :active, initial: true
    state :inactive

    event :deactivate do
      transitions from: :active, to: :inactive
    end

    event :activate do
      transitions from: :inactive, to: :active
    end
  end

  validates :first_name, :last_name, presence: true

  def full_name
    "#{first_name} #{last_name}".strip
  end
end
