class Channel < ApplicationRecord
  belongs_to :course
  has_many :posts, dependent: :destroy
end
