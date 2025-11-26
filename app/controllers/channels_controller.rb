class ChannelsController < ApplicationController
  def index
    course = Course.find(params[:course_id])
    channels = course.channels
    render json: channels.as_json(only: [:id, :name, :description, :course_id, :created_at, :updated_at])
  end

  def show
    course = Course.find(params[:course_id])
    channel = course.channels.find(params[:id])
    render json: channel.as_json(only: [:id, :name, :description, :course_id, :created_at, :updated_at])
  end

  def create
    course = Course.find(params[:course_id])
    channel = course.channels.new(channel_params)
    if channel.save
      render json: channel.as_json(only: [:id, :name, :description, :course_id, :created_at, :updated_at]), status: :created
    else
      render json: { errors: channel.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def update
    course = Course.find(params[:course_id])
    channel = course.channels.find(params[:id])
    if channel.update(channel_params)
      render json: channel.as_json(only: [:id, :name, :description, :course_id, :created_at, :updated_at])
    else
      render json: { errors: channel.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    course = Course.find(params[:course_id])
    channel = course.channels.find(params[:id])
    channel.destroy
    head :no_content
  end

  private

  def channel_params
    params.require(:channel).permit(:name, :description)
  end
end
