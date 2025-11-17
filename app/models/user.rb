class User < ApplicationRecord
  has_many :course_enrollments, dependent: :destroy
  has_many :courses, through: :course_enrollments

  has_many :courses_created, class_name: "Course", foreign_key: "created_by", dependent: :nullify

  has_many :posts, dependent: :nullify
  has_many :comments, dependent: :nullify
  has_many :post_upvotes, dependent: :destroy
  has_many :comment_upvotes, dependent: :destroy
end
