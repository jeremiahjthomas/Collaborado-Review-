class ChannelsController < ApplicationController
  def index
    course = Course.find(params[:course_id])
    channels = course.channels
    render json: channels.as_json(only: [:id, :name, :description, :course_id, :created_at, :updated_at])
  end
end
