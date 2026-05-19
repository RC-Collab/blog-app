class PagesController < ApplicationController
  def home
    @post = Post.new
    @pagy, @posts = pagy(Post.with_feed_data.search(params[:q]).filter_by_date(params[:date_filter]).sorted_by(params[:sort]), items: 8)
  end
end
