class Post < ApplicationRecord
  belongs_to :channel
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :post_upvotes, dependent: :destroy

  # We use a column named `type` per schema but disable STI so Rails won't treat it as inheritance
  self.inheritance_column = :_type_disabled
end
