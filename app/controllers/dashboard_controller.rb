class DashboardController < ApplicationController
  before_action :require_login
  before_action :require_role_selection

  def index
    @user = current_user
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
