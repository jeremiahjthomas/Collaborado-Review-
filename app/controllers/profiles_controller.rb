class ProfilesController < ApplicationController
  before_action :require_login

  def edit
    @user = current_user
  end

  def update
    @user = current_user
    base_params = params.require(:user).permit(:first_name, :last_name)

    if @user.update(base_params)
      redirect_to dashboard_path, notice: "Profile updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end
end
