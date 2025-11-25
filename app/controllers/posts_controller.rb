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
