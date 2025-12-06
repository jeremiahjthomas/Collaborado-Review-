class RewardsController < ApplicationController
  before_action :require_login

  def show
    @post_upvotes_by_course = current_user.posts
                                       .includes(:channel)
                                       .group_by { |p| p.channel.course }
                                       .transform_values { |posts| posts.sum(&:upvote_count) }

    @comment_upvotes_by_course = current_user.comments
                                             .includes(post: :channel)
                                             .group_by { |c| c.post.channel.course }
                                             .transform_values { |comments| comments.sum(&:upvote_count) }

    @total_upvotes_by_course = {}
    all_courses = @post_upvotes_by_course.keys | @comment_upvotes_by_course.keys
    all_courses.each do |course|
      posts_count = @post_upvotes_by_course[course] || 0
      comments_count = @comment_upvotes_by_course[course] || 0
      @total_upvotes_by_course[course] = posts_count + comments_count
    end
  end
end
