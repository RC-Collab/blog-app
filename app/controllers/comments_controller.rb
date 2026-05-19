class CommentsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_post
  before_action :set_comment, only: [:destroy]

  def create
    @comment = @post.comments.build(comment_params)
    @comment.user = current_user

    if @comment.save
      create_notification(@comment)
      redirect_to @post, notice: "Comment added successfully!"
    else
      redirect_to @post, alert: @comment.errors.full_messages.join(", ")
    end
  end

  def destroy
    if @comment.user == current_user || current_user.admin?
      @comment.destroy
      redirect_to @post, notice: "Comment deleted."
    else
      redirect_to @post, alert: "You can only delete your own comments."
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
    params.require(:comment).permit(:content)
  end

  def create_notification(comment)
    return if @post.user == current_user

    Notification.create!(
      recipient: @post.user,
      actor: current_user,
      post: @post,
      comment: comment,
      action: "commented"
    )
  end
end
