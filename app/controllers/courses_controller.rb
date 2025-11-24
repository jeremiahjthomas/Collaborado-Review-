class CoursesController < ApplicationController
  before_action :require_login
  before_action :set_course, only: %i[show edit update destroy]
  before_action :require_professor!, only: %i[new create edit update destroy]

  def index
    @courses = Course.all
  end

  def show
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    @course.created_by = current_user.id
    if @course.save
      redirect_to @course, notice: 'Course was successfully created'
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      redirect_to @course, notice: 'Course was successfully updated'
    else
      render :edit
    end
  end

  def destroy
    @course.destroy
    redirect_to dashboard_path, notice: 'Course was successfully deleted'
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :crn, :description)
  end

  def require_professor!
    unless current_user&.role == 'prof'
      redirect_to dashboard_path, alert: 'Access Denied'
    end
  end
end
