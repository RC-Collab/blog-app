class PostImage < ApplicationRecord
  belongs_to :post
  has_one_attached :image

  validate :image_type_and_size

  private

  def image_type_and_size
    return unless image.attached?

    errors.add(:image, "must be JPEG, PNG, or WEBP") unless image.content_type.in?(%w[image/jpeg image/png image/webp image/jpg])
    errors.add(:image, "must be less than 5MB") if image.byte_size > 5.megabytes
  end
end
