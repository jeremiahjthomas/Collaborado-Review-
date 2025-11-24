class CoursesController < ApplicationController
  before_action :require_login
  before_action :require_professor, only: [:new, :create]

  def index
  end

  def show
  end

  def new
  end

  def create
    @course = Course.new(course_params)
    @course.creator = current_user
    
    if @course.save
      redirect_to @course
    else
      render :new
    end
  end

  def edit
  end

  def update
  end

  def destroy
  end

  private

  def course_params
    params.require(:course).permit(:name, :crn, :description)
  end

  def require_professor
    unless current_user&.role == "prof"
      flash[:alert] = "You are not authorized to perform this action."
      redirect_to dashboard_path
    end
  end
end