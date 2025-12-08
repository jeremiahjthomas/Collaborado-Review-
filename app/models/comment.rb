class Comment < ApplicationRecord
  belongs_to :post
  belongs_to :user

  # nested replies
  belongs_to :parent, class_name: "Comment", optional: true
  has_many :replies, class_name: "Comment", foreign_key: :parent_id, dependent: :destroy


  has_many :comment_upvotes, dependent: :destroy
  validates :content, presence: true
end
