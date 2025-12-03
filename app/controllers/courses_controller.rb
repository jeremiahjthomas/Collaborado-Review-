class CoursesController < ApplicationController
  before_action :require_login
  before_action :require_professor, only: [ :new, :create, :edit, :update, :destroy ]
  before_action :set_course, only: [ :show, :edit, :update, :destroy ]

  def index
    @courses = Course.all

    # Filter by department if specified
    if params[:department].present? && params[:department] != 'all'
      @courses = @courses.where(department: params[:department])
    end

    # Search by name, course code, or instructor if specified
    if params[:search].present?
      search_term = params[:search].downcase
      @courses = @courses.where(
        "LOWER(name) LIKE ? OR LOWER(course_code) LIKE ? OR LOWER(instructor) LIKE ?",
        "%#{search_term}%",
        "%#{search_term}%",
        "%#{search_term}%"
      )
    end

    @courses = @courses.order(:department, :course_code, :name)
    
    # Get departments for the filter dropdown
    @departments = Course.distinct.pluck(:department).compact.sort
  end

  def show
    @channels = @course.channels.order(created_at: :asc)
    @channels = filter_channels(@channels, params[:search]) if params[:search].present?
    @channels = @channels.page(params[:page]).per(10)
  end

  def new
    @course = Course.new
  end

  def create
    @course = Course.new(course_params)
    @course.creator = current_user

    if @course.save
      flash[:notice] = "Course was successfully created."
      redirect_to @course
    else
      render :new
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      flash[:notice] = "Course was successfully updated."
      redirect_to @course
    else
      render :edit
    end
  end

  def destroy
    @course.destroy
    flash[:notice] = "Course was successfully deleted."
    redirect_to dashboard_path
  end

  private

  def set_course
    @course = Course.find(params[:id])
  end

  def course_params
    params.require(:course).permit(:name, :department, :course_code, :instructor, :description, :crn)
  end

  def require_professor
    unless current_user&.role == "professor"
      flash[:alert] = "Access Denied"
      redirect_to dashboard_path
    end
  end

  def filter_channels(channels, search_term)
    return channels if search_term.blank?
    
    channels.where(
      "LOWER(name) LIKE ? OR LOWER(description) LIKE ?",
      "%#{search_term.downcase}%",
      "%#{search_term.downcase}%"
    )
  end
end
