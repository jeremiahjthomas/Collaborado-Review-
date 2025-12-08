class CommentsController < ApplicationController
  before_action :set_post
  before_action :set_comment, only: [ :upvote, :remove_upvote, :edit, :update, :destroy ]

  def create
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user
    @comment.parent_id = params[:parent_id] if params[:parent_id].present?

    if @comment.save
      redirect_to @post, notice: "Comment posted."
    else
      redirect_to @post, alert: "Could not post comment."
    end
  end

  def edit
  end

  def update
    if @comment.update(comment_params)
      redirect_to @post, notice: "Comment updated."
    else
      render :edit, alert: "Could not update comment."
    end
  end

  def destroy
    @comment.destroy
    redirect_to @post, notice: "Comment deleted."
  end

  # POST /comments/:id/upvote
  def upvote
    upvote = @comment.comment_upvotes.find_or_initialize_by(user: current_user)
    if upvote.new_record? && upvote.save
      @comment.increment!(:upvote_count)
      redirect_back fallback_location: post_path(@comment.post), notice: "Comment upvoted."
    else
      redirect_back fallback_location: post_path(@comment.post), alert: "Already upvoted."
    end
  end

  # DELETE /comments/:id/upvote
  def remove_upvote
    upvote = @comment.comment_upvotes.find_by(user: current_user)
    if upvote
      upvote.destroy
      @comment.decrement!(:upvote_count)
      redirect_back fallback_location: post_path(@comment.post), notice: "Upvote removed."
    else
      redirect_back fallback_location: post_path(@comment.post), alert: "You haven't upvoted this comment."
    end
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def set_comment
    @comment = @post.comments.find(params[:id])
  end

  def comment_params
    params.require(:comment).permit(:content, :parent_id)
  end
end
