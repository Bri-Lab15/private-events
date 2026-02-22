class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :created_events,
           foreign_key: :creator_id,
           class_name: "Event",
           dependent: :destroy

  has_many :attendances,
           foreign_key: :attendee_id,
           dependent: :destroy

  has_many :attended_events,
           through: :attendances,
           source: :attended_event

  def upcoming_events
    attended_events.upcoming
  end

  def past_events
    attended_events.past
  end
end
