class UsersController < ApplicationController
  before_action :require_login
  before_action :require_role_selection, except: [:select_role, :update_role]

  def select_role
    @user = current_user
    redirect_to dashboard_path if @user.role.present?
  end

  def update_role
    @user = current_user
    
    if valid_role?(params[:role])
      @user.update!(role: params[:role])
      redirect_to dashboard_path, notice: "Role selected successfully!"
    else
      flash.now[:alert] = "Please select a valid role."
      render :select_role
    end
  end

  private

  def valid_role?(role)
    %w[prof ta student].include?(role)
  end

  def require_role_selection
    redirect_to select_role_path if current_user&.role.blank?
  end
end