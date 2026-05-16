class User < ApplicationRecord
  include AASM
  include PgSearch::Model

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :trackable

  belongs_to :residence, optional: true
  has_many :pets, dependent: :destroy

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

  pg_search_scope :search_by_name_or_email,
                  against: [ :first_name, :last_name, :email ],
                  using: { tsearch: { prefix: true } }

  validates :first_name, :last_name, presence: true

  def full_name
    "#{first_name} #{last_name}".strip
  end
end
