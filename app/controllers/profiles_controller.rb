class ProfilesController < ApplicationController
  before_action :require_login
  before_action :redirect_if_role_present, only: :select_role

  def edit
    @user = current_user
  end

  # first-time role selection only
  def select_role
    @user = current_user
  end

  def update
    @user = current_user
    # Only allow updating role during first-time selection via select_role path
    base_params = params.require(:user).permit(:first_name, :last_name)
    allow_role = @user.role.blank? && request.path == select_role_path
    base_params[:role] = params[:user][:role] if allow_role

    if @user.update(base_params)
      notice = allow_role ? "Role saved successfully." : "Profile updated successfully."
      redirect_to dashboard_path, notice: notice
    else
      target_view = allow_role ? :select_role : :edit
      render target_view, status: :unprocessable_entity
    end
  end

  private

  def redirect_if_role_present
    if current_user.role.present?
      redirect_to dashboard_path
    end
  end
end
