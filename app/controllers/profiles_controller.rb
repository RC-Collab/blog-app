class ProfilesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_user

  def show
    @posts = @user.posts.with_feed_data.order(created_at: :desc)
    @total_posts = @posts.size
    @total_likes_received = Like.joins(:post).where(posts: { user_id: @user.id }).count
    @total_comments_received = Comment.joins(:post).where(posts: { user_id: @user.id }).count
  end

  def edit
  end

  def update
    if @user.update(profile_params)
      redirect_to profile_path, notice: "Profile updated successfully!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_user
    @user = current_user
  end

  def profile_params
    params.require(:user).permit(:name, :address, :contact_number, :gender, :bio, :avatar)
  end
end
