module ApplicationHelper
  def can_manage_courses?(user)
    user&.role == "prof"
  end
end
