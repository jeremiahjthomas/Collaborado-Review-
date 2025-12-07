class DashboardController < ApplicationController
  include ApplicationHelper

  before_action :require_login

  def index
    @user = current_user
    @courses = user_courses(@user)
    @recent_posts = recent_posts_for_courses(@courses)
  end
end
