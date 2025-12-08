class Post < ApplicationRecord
  belongs_to :channel
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :post_upvotes, dependent: :destroy
  has_many :upvoters, through: :post_upvotes, source: :user

  # We use a column named `type` per schema but disable STI so Rails won't treat it as inheritance
  self.inheritance_column = :_type_disabled

  # Validations
  validates :title, presence: true, length: { maximum: 255 }
  validates :content, presence: true
  validates :type, presence: true, inclusion: { in: [ "question", "note" ] }
  validates :upvote_count, numericality: { greater_than_or_equal_to: 0 }

  # Scopes for sorting and filtering
  scope :questions, -> { where(type: "question") }
  scope :notes, -> { where(type: "note") }
  scope :resolved, -> { where(resolved: true) }
  scope :unresolved, -> { where(resolved: false) }
  scope :newest_first, -> { order(created_at: :desc) }
  scope :oldest_first, -> { order(created_at: :asc) }
  scope :most_upvoted, -> { order(upvote_count: :desc) }

  # Instance methods
  def question?
    type == "question"
  end

  def note?
    type == "note"
  end

  def upvoted_by?(user)
    return false unless user
    post_upvotes.exists?(user_id: user.id)
  end
end
