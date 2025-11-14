class Course < ApplicationRecord
  belongs_to :creator, class_name: "User", foreign_key: "created_by", optional: true

  has_many :course_enrollments, dependent: :destroy
  has_many :users, through: :course_enrollments

  has_many :channels, dependent: :destroy
end
