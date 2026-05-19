class UsersController < ApplicationController
  def show
    @user = User.find(params[:id])
    @posts = @user.posts.with_feed_data.order(created_at: :desc)
    @total_posts = @posts.size
    @total_likes_received = Like.joins(:post).where(posts: { user_id: @user.id }).count
    @total_comments_received = Comment.joins(:post).where(posts: { user_id: @user.id }).count
  end
end
