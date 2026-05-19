class PostsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_post, only: [:show, :edit, :update, :destroy]
  before_action :authorize_user!, only: [:edit, :update]

  def index
    @post = Post.new
    @pagy, @posts = pagy(filtered_posts, items: 8)
  end

  def show
    @comments = @post.comments.includes(:user).order(created_at: :asc)
    @comment = @post.comments.build
  end

  def new
    @post = Post.new
  end

  def edit
  end

  def create
    @post = current_user.posts.build(post_params.except(:images))
    attach_images(@post)

    if @post.save
      redirect_to @post, notice: "Post created!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    attach_images(@post)

    if @post.update(post_params.except(:images))
      redirect_to @post, notice: "Post updated!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    unless @post.user == current_user || current_user&.admin?
      redirect_to posts_path, alert: "You can only delete your own posts."
      return
    end

    @post.destroy
    redirect_to current_user&.admin? ? admin_posts_path : profile_path, notice: "Post was successfully deleted."
  end

  private

  def filtered_posts
    Post.with_feed_data.search(params[:q]).filter_by_date(params[:date_filter]).sorted_by(params[:sort])
  end

  def attach_images(post)
    Array(params.dig(:post, :images)).reject(&:blank?).each do |image|
      post.post_images.build(image: image)
    end
  end

  def set_post
    @post = Post.with_feed_data.find(params[:id])
  end

  def post_params
    params.require(:post).permit(:title, :body, images: [])
  end

  def authorize_user!
    unless @post.user == current_user || current_user&.admin?
      redirect_to posts_path, alert: "You can only edit or delete your own posts."
    end
  end
end
