class DashboardController < ApplicationController
  include ApplicationHelper
  
  before_action :require_login
  before_action :require_role_selection

  def index
    @user = current_user
    @courses = user_courses(@user)
    @recent_posts = recent_posts_for_courses(@courses)
  end

  private

  def require_role_selection
    if current_user&.role.blank?
      redirect_to select_role_path, notice: "Please select your role first."
    end
  end
end
