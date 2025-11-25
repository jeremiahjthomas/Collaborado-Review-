class PostsController < ApplicationController
  before_action :set_post, only: [ :show, :edit, :update, :destroy, :upvote, :remove_upvote ]
  before_action :set_channel, only: [ :index, :new, :create ]

  # GET /channels/:channel_id/posts/new
  def new
    @post = @channel.posts.build
  end

  # POST /channels/:channel_id/posts
  def create
    @post = @channel.posts.build(post_params)
    @post.user = current_user
    @post.upvote_count = 0

    if @post.save
      redirect_to @post, notice: "Post was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # GET /posts/:id/edit
  def edit
    # Ensure user owns the post
    unless can_edit_post?(@post)
      redirect_to @post, alert: "You are not authorized to edit this post."
    end
  end

  # GET /posts/:id
  def show
    @comments = @post.comments.includes(:user, :comment_upvotes).order(created_at: :asc)
    @user_upvoted = current_user && @post.post_upvotes.exists?(user_id: current_user.id)

    respond_to do |format|
      format.html
      format.json { render json: @post.as_json(include: :user) }
    end
  end

  def index
    @posts = @channel.posts.includes(:user, :post_upvotes)

    # Filter by type if specified
    if params[:type].present? && [ "question", "note" ].include?(params[:type])
      @posts = @posts.where(type: params[:type])
    end

    # Sort posts
    case params[:sort]
    when "old"
      @posts = @posts.order(created_at: :asc)
    when "resolved"
      @posts = @posts.where(resolved: true).order(created_at: :desc)
    when "unresolved"
      @posts = @posts.where(resolved: false).order(created_at: :desc)
    else # 'new' or default
      @posts = @posts.order(created_at: :desc)
    end

    @posts = @posts.page(params[:page]).per(20) if defined?(Kaminari)
  end

  # PATCH/PUT /posts/:id
  def update
    unless can_edit_post?(@post)
      redirect_to @post, alert: "You are not authorized to edit this post."
      return
    end

    if @post.update(post_params)
      redirect_to @post, notice: "Post was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /posts/:id
  def destroy
    unless can_delete_post?(@post)
      redirect_to @post, alert: "You are not authorized to delete this post."
      return
    end

    @post.destroy
    redirect_to channel_posts_url(@post.channel), notice: "Post was successfully deleted."
  end

  # POST /posts/:id/upvote
  def upvote
    unless current_user
      redirect_to @post, alert: "You must be logged in to upvote."
      return
    end

    upvote = @post.post_upvotes.find_or_initialize_by(user: current_user)

    if upvote.new_record?
      if upvote.save
        @post.increment!(:upvote_count)
        redirect_to @post, notice: "Post upvoted successfully."
      else
        redirect_to @post, alert: "Unable to upvote post."
      end
    else
      redirect_to @post, notice: "You have already upvoted this post."
    end
  end

  # DELETE /posts/:id/upvote
  def remove_upvote
    unless current_user
      redirect_to @post, alert: "You must be logged in."
      return
    end

    upvote = @post.post_upvotes.find_by(user: current_user)

    if upvote
      upvote.destroy
      @post.decrement!(:upvote_count)
      redirect_to @post, notice: "Upvote removed successfully."
    else
      redirect_to @post, alert: "You have not upvoted this post."
    end
  end

  private

  def set_post
    @post = Post.find(params[:id])
  end

  def set_channel
    @channel = Channel.find(params[:channel_id])
  end

  def post_params
    params.require(:post).permit(:title, :content, :type, :resolved)
  end

  def can_edit_post?(post)
    current_user && (current_user.id == post.user_id || current_user.role == "professor")
  end

  def can_delete_post?(post)
    current_user && (current_user.id == post.user_id || current_user.role == "professor")
  end
end
