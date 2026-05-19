class User < ApplicationRecord
  attr_accessor :otp

  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_posts, through: :likes, source: :post
  has_many :notifications, foreign_key: :recipient_id, dependent: :destroy, inverse_of: :recipient
  has_many :sent_notifications, class_name: "Notification", foreign_key: :actor_id, dependent: :destroy, inverse_of: :actor

  has_one_attached :avatar

  validates :name, length: { maximum: 100 }, allow_blank: true
  validates :address, length: { maximum: 200 }, allow_blank: true
  validates :contact_number, length: { maximum: 20 }, allow_blank: true
  validates :bio, length: { maximum: 500 }, allow_blank: true
  validate :avatar_type_and_size

  def display_name
    name.present? ? name : email.split('@').first
  end

  def unread_notifications_count
    notifications.unread.count
  end

  private

  def avatar_type_and_size
    return unless avatar.attached?

    errors.add(:avatar, "must be JPEG, PNG, or WEBP") unless avatar.content_type.in?(%w[image/jpeg image/png image/webp image/jpg])
    errors.add(:avatar, "must be less than 3MB") if avatar.byte_size > 3.megabytes
  end
end
