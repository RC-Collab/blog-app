module Admin
  class DashboardController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!

    def index
      @users_count = User.count
      @posts_count = Post.count
      @comments_count = Comment.count
      @likes_count = Like.count
      @recent_users = User.order(created_at: :desc).limit(5)
      @recent_posts = Post.includes(:user).order(created_at: :desc).limit(5)
    end
  end
end
