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
    permitted = params.require(:user).permit(:first_name, :last_name, :role)

    if @user.update(permitted)
      if @user.role.present? && params[:from_select_role]
        redirect_to dashboard_path, notice: "Role saved successfully."
      else
        redirect_to dashboard_path, notice: "Profile updated successfully."
      end
    else
      target_view = params[:from_select_role] ? :select_role : :edit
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
