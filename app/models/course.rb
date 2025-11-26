class Course < ApplicationRecord
  belongs_to :creator, class_name: "User", foreign_key: "created_by", optional: true

  has_many :course_enrollments, dependent: :destroy
  has_many :users, through: :course_enrollments

  has_many :channels, dependent: :destroy

  after_create :ensure_default_channel

  private

  def ensure_default_channel
    channels.create!(
      name: "#{name} - General Discussion",
      description: "Welcome to the general discussion channel for #{name}! This is a space for course-wide announcements, general questions, and open discussions about any topics related to the course."
    ) if channels.count.zero?
  end
end
