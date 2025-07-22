class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable
  # events I organize
  has_many :organized_events,
           class_name: "Event",
           foreign_key: "creator_id",
           dependent: :destroy

  # events I attend
  has_many :attendances, dependent: :destroy
  has_many :attended_events,
           through: :attendances,
           source: :event
end
