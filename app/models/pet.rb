class Pet < ApplicationRecord
  include AASM
  include PgSearch::Model

  belongs_to :user
  belongs_to :animal_type
  belongs_to :breed
  has_many :pet_vaccines, dependent: :destroy
  has_many :pet_photos, dependent: :destroy
  has_many :vaccines, through: :pet_vaccines

  aasm column: :status do
    state :active, initial: true
    state :deceased
    state :lost
    state :adopted

    event :mark_deceased do
      transitions from: :active, to: :deceased
    end

    event :mark_lost do
      transitions from: :active, to: :lost
    end

    event :mark_adopted do
      transitions from: :active, to: :adopted
    end

    event :reactivate do
      transitions from: [ :deceased, :lost, :adopted ], to: :active
    end
  end

  pg_search_scope :search_by_name,
                  against: [ :name, :color, :description ],
                  associated_against: {
                    animal_type: [ :name ],
                    breed: [ :name ]
                  },
                  using: { tsearch: { prefix: true } }

  validates :name, :birth_date, presence: true
  validates :weight, numericality: { greater_than: 0 }, allow_nil: true

  def age
    return nil unless birth_date

    now = Time.zone.now
    years = now.year - birth_date.year
    years -= 1 if now.month < birth_date.month || (now.month == birth_date.month && now.day < birth_date.day)
    years
  end

  def primary_photo
    pet_photos.find_by(is_primary: true) || pet_photos.first
  end
end
