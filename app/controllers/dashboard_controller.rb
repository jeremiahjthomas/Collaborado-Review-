class DashboardController < ApplicationController
  before_action :require_login
  before_action :require_role_selection

  def index
    @user = current_user

    # Get courses user is enrolled in
    enrolled_courses = @user.courses.includes(:creator)

    # Get courses user created (for professors)
    created_courses = @user.courses_created.includes(:creator)

    # Combine and remove duplicates
    @courses = (enrolled_courses + created_courses).uniq

    # Get recent posts from all user's courses
    course_ids = @courses.pluck(:id)
    @recent_posts = Post.joins(channel: :course)
                        .where(courses: { id: course_ids })
                        .includes(:user, :channel)
                        .order(created_at: :desc)
                        .limit(10)
  end

  private

  def require_login
    unless current_user
      redirect_to root_path, alert: "Please sign in to access this page."
    end
  end

  def require_role_selection
    if current_user&.role.blank?
      redirect_to select_role_path, notice: "Please select your role first."
    end
  end
end
