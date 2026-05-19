class LikesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post

  def create
    like = @post.likes.find_or_initialize_by(user: current_user)

    if like.save
      create_notification("liked")
      redirect_back fallback_location: @post, notice: "Post liked."
    else
      redirect_back fallback_location: @post, alert: like.errors.full_messages.to_sentence
    end
  end

  def destroy
    @post.likes.where(user: current_user).destroy_all
    redirect_back fallback_location: @post, notice: "Post unliked."
  end

  private

  def set_post
    @post = Post.find(params[:post_id])
  end

  def create_notification(action)
    return if @post.user == current_user

    Notification.find_or_create_by!(
      recipient: @post.user,
      actor: current_user,
      post: @post,
      action: action
    )
  end
end
