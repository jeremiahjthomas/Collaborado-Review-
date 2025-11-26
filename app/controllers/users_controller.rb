class UsersController < ApplicationController
  before_action :require_login
  before_action :require_role_selection

  private

  def require_role_selection
    redirect_to select_role_path if current_user&.role.blank?
  end
end
