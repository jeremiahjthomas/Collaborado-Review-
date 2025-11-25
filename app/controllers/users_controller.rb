class UsersController < ApplicationController
  before_action :require_login
  before_action :require_role_selection, except: [ :select_role, :update_role ]

  def select_role
    @user = current_user
    # Allow users to change their role by removing the redirect
  end

  def update_role
    @user = current_user

    if valid_role?(params[:role])
      was_role_change = @user.role.present?
      @user.update!(role: params[:role])
      message = was_role_change ? "Role updated successfully!" : "Role selected successfully!"
      redirect_to dashboard_path, notice: message
    else
      flash.now[:alert] = "Please select a valid role."
      render :select_role
    end
  end

  private

  def valid_role?(role)
    %w[professor ta student].include?(role)
  end

  def require_role_selection
    redirect_to select_role_path if current_user&.role.blank?
  end
end
