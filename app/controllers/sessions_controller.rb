class SessionsController < ApplicationController
  skip_before_action :verify_authenticity_token, only: [ :create, :destroy ]
  def create
    auth_hash = request.env["omniauth.auth"]

    user = User.from_google(auth_hash)

    if user
      session[:user_id] = user.id
      redirect_path = user.admin? ? courses_path : dashboard_path
      redirect_to redirect_path, notice: "Successfully signed in!"
    else
      redirect_to root_path, alert: "Authentication failed. Please use a valid @tamu.edu email address."
    end
  end

  def destroy
    session[:user_id] = nil
    redirect_to root_path, notice: "Successfully signed out!"
  end

  def failure
    redirect_to root_path, alert: "Authentication failed. Please try again."
  end
end
