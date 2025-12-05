module Admin
  class UsersController < ApplicationController
    before_action :require_login
    before_action :require_admin
    before_action :set_user, only: [ :edit, :update ]

    def index
      @users = User.order(:last_name, :first_name)

      # Filter by role
      if params[:role].present?
        if params[:role] == "none"
          @users = @users.where(role: nil)
        else
          @users = @users.where(role: params[:role])
        end
      end

      # Search by name, email, or netid
      if params[:search].present?
        search_term = "%#{params[:search].downcase}%"
        @users = @users.where(
          "LOWER(first_name) LIKE :term OR LOWER(last_name) LIKE :term OR LOWER(email) LIKE :term OR LOWER(netid) LIKE :term",
          term: search_term
        )
      end

      @users = @users.page(params[:page]).per(20)
    end

    def edit
    end

    def update
      if @user.update(user_params)
        redirect_to admin_users_path, notice: "User role updated successfully."
      else
        render :edit, status: :unprocessable_entity
      end
    end

    private

    def set_user
      @user = User.find(params[:id])
    end

    def user_params
      params.require(:user).permit(:role)
    end

    def require_admin
      unless current_user&.admin?
        redirect_to dashboard_path, alert: "You are not authorized to access this page."
      end
    end
  end
end
