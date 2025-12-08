class ChannelsController < ApplicationController
  before_action :require_login
  before_action :set_course
  before_action :set_channel, only: [ :show, :edit, :update, :destroy ]
  before_action :require_enrollment, only: [ :show ]

  def show
    @posts = @channel.posts
    @posts = filter_posts(@posts, params[:type], params[:status])
    @posts = sort_posts(@posts, params[:sort])
    @posts = @posts.page(params[:page]).per(10)
  end

  def new
    @channel = @course.channels.new
  end

  def edit
  end

  def create
    @channel = @course.channels.new(channel_params)

    if @channel.save
      redirect_to course_path(@course), notice: "Channel created successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @channel.update(channel_params)
      redirect_to course_path(@course), notice: "Channel updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @channel.destroy
    redirect_to course_path(@course), notice: "Channel deleted successfully."
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_channel
    @channel = @course.channels.find(params[:id])
  end

  def channel_params
    params.require(:channel).permit(:name, :description)
  end

  def filter_posts(posts, type_param, status_param)
    posts = posts.where(type: type_param) if type_param.present? && type_param != "all"

    if status_param.present? && status_param != "all"
      posts = status_param == "resolved" ? posts.resolved : posts.unresolved
    end

    posts
  end

  def sort_posts(posts, sort_param)
    case sort_param
    when "oldest"
      posts.oldest_first
    when "most_upvoted"
      posts.most_upvoted
    else
      posts.newest_first
    end
  end

  def require_enrollment
    unless current_user.admin? || current_user.moderator? || @course.enrolled_by?(current_user)
      redirect_to course_path(@course), alert: "You must join the course to view its channels."
    end
  end
end
