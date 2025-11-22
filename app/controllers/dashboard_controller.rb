class DashboardController < ApplicationController
  before_action :require_login

  def index
    @user = current_user
  end

  private

  def require_login
    unless current_user
      redirect_to root_path, alert: "Please sign in to access this page."
    end
  end
end
