module ApplicationHelper
  def can_manage_courses?(user = current_user)
    user&.role == "professor"
  end

  def can_manage_channels?(user = current_user)
    user&.role == "professor" || user&.role == "ta"
  end
  
  def user_courses(user)
    # Get courses user is enrolled in
    enrolled_courses = user.courses.includes(:creator)

    # Get courses user created (for professors)
    created_courses = user.courses_created.includes(:creator)

    # Combine and remove duplicates
    (enrolled_courses + created_courses).uniq
  end
  
  def recent_posts_for_courses(courses, limit: 6)
    course_ids = courses.pluck(:id)
    Post.joins(channel: :course)
        .where(courses: { id: course_ids })
        .includes(:user, :channel)
        .order(created_at: :desc)
        .limit(limit)
  end
end
