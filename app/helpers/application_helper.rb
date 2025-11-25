module ApplicationHelper
  def can_manage_courses?(user = current_user)
    user&.role == "professor"
  end
end
