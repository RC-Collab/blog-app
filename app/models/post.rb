class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :post_images, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_users, through: :likes, source: :user
  has_rich_text :body
  
  accepts_nested_attributes_for :post_images, allow_destroy: true
  
  validates :title, presence: true, length: { minimum: 3, maximum: 200 }
  validates :body, presence: true
  validate :post_images_type_and_size

  scope :with_feed_data, -> { includes(:user, :likes, :comments, post_images: { image_attachment: :blob }) }
  
  def liked_by?(user)
    return false unless user

    likes.exists?(user: user)
  end

  def first_image
    post_images.detect { |post_image| post_image.image.attached? }
  end

  def likes_count
    likes.size
  end

  def comments_count
    comments.size
  end

  def self.search(query)
    return all if query.blank?

    left_joins(:rich_text_body).where(
      "posts.title LIKE :query OR action_text_rich_texts.body LIKE :query",
      query: "%#{sanitize_sql_like(query)}%"
    )
  end

  def self.filter_by_date(filter)
    case filter
    when "today"
      where(created_at: Time.zone.today.all_day)
    when "week"
      where(created_at: Time.zone.now.all_week)
    when "month"
      where(created_at: Time.zone.now.all_month)
    else
      all
    end
  end

  def self.sorted_by(sort)
    case sort
    when "most_liked"
      left_joins(:likes).group(:id).order(Arel.sql("COUNT(likes.id) DESC"), created_at: :desc)
    when "most_commented"
      left_joins(:comments).group(:id).order(Arel.sql("COUNT(comments.id) DESC"), created_at: :desc)
    else
      order(created_at: :desc)
    end
  end

  private
  
  def post_images_type_and_size
    post_images.each do |post_image|
      next unless post_image.image.attached?

      errors.add(:images, "must be JPEG, PNG, or WEBP") unless post_image.image.content_type.in?(%w[image/jpeg image/png image/webp image/jpg])
      errors.add(:images, "must be less than 5MB each") if post_image.image.byte_size > 5.megabytes
    end
  end
end
