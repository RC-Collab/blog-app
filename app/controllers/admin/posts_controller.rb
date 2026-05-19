module Admin
  class PostsController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!

    def index
      @posts = Post.includes(:user, :comments, :likes).order(created_at: :desc)
    end

    def destroy
      Post.find(params[:id]).destroy
      redirect_to admin_posts_path, notice: "Post deleted."
    end
  end
end
