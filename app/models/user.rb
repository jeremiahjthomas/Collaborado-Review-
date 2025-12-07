class User < ApplicationRecord
  VALID_ROLES = %w[student moderator admin].freeze

  has_many :course_enrollments, dependent: :destroy
  has_many :courses, through: :course_enrollments

  has_many :courses_created, class_name: "Course", foreign_key: "created_by", dependent: :nullify

  has_many :posts, dependent: :nullify
  has_many :comments, dependent: :nullify
  has_many :post_upvotes, dependent: :destroy
  has_many :comment_upvotes, dependent: :destroy

  validates :email, presence: true, uniqueness: true
  validates :first_name, presence: true
  validates :last_name, presence: true
  validates :role, inclusion: { in: VALID_ROLES, allow_nil: true }

  # Set default role to student
  after_initialize :set_default_role, if: :new_record?

  def set_default_role
    self.role ||= 'student'
  end

  # Role check methods
  def admin?
    role == "admin"
  end

  def moderator?
    role == "moderator"
  end

  def student?
    role == "student"
  end

  # Create or find user from Google OAuth
  def self.from_google(auth_hash)
    # Check if email domain is allowed
    email = auth_hash.info.email
    unless email.end_with?("@tamu.edu")
      return nil # Return nil for unauthorized domains
    end

    # Find or create user
    where(email: email).first_or_create do |user|
      # Split the full name into first and last name
      name_parts = auth_hash.info.name.split(" ")
      user.first_name = name_parts.first
      user.last_name = name_parts[1..-1].join(" ") if name_parts.length > 1
      user.provider = auth_hash.provider
      user.google_uid = auth_hash.uid
      user.netid = email.split("@").first # Extract NetID from email
    end
  end

  def full_name
    "#{first_name} #{last_name}".strip
  end
end
