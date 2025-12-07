module ApplicationHelper
  def can_manage_courses?(user = current_user)
    user&.admin?
  end

  def can_manage_channels?(user = current_user)
    user&.admin? || user&.moderator?
  end

  def user_courses(user)
    case user.role
    when "student"
      # Students see only courses they've enrolled in
      user.courses.includes(:creator)
    when "admin", "moderator"
      # Admins and Moderators see all courses they created plus enrolled courses
      enrolled_courses = user.courses.includes(:creator)
      created_courses = user.courses_created.includes(:creator)
      (enrolled_courses + created_courses).uniq
    else
      Course.none
    end
  end

  def recent_posts_for_courses(courses, limit: 6)
    course_ids = courses.pluck(:id)
    Post.joins(channel: :course)
        .where(courses: { id: course_ids })
        .includes(:user, :channel, :post_upvotes, comments: :comment_upvotes)
        .order(created_at: :desc)
        .limit(limit)
  end
end
