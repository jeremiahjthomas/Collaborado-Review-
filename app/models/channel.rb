class Channel < ApplicationRecord
  belongs_to :course
  has_many :posts, dependent: :destroy

  validates :name, presence: true

  # Search channels by name, description, post titles, post content, and comment content
  scope :search_by_content, ->(search_term) {
    return all if search_term.blank?

    search_term = search_term.downcase

    joins("LEFT JOIN posts ON posts.channel_id = channels.id")
      .joins("LEFT JOIN comments ON comments.post_id = posts.id")
      .where(
        "LOWER(channels.name) LIKE ? OR LOWER(channels.description) LIKE ? OR LOWER(posts.title) LIKE ? OR LOWER(posts.content) LIKE ? OR LOWER(comments.content) LIKE ?",
        "%#{search_term}%",
        "%#{search_term}%",
        "%#{search_term}%",
        "%#{search_term}%",
        "%#{search_term}%"
      )
      .distinct
  }
end
