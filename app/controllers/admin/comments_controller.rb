module Admin
  class CommentsController < ApplicationController
    before_action :authenticate_user!
    before_action :require_admin!

    def index
      @comments = Comment.includes(:user, :post).order(created_at: :desc)
    end

    def destroy
      Comment.find(params[:id]).destroy
      redirect_to admin_comments_path, notice: "Comment deleted."
    end
  end
end
