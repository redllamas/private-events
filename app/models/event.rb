class Event < ApplicationRecord
  belongs_to :creator,
             class_name: "User",
             foreign_key: "creator_id"

  has_many :attendances, dependent: :destroy
  has_many :attendees,
           through: :attendances,
           source: :user

  validates :name, :description, :location, :date, presence: true
  scope :past,     -> { where("date < ?", Date.today) }
  scope :upcoming, -> { where("date >= ?", Date.today) }
end
