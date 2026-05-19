class Notification < ApplicationRecord
  belongs_to :recipient, class_name: "User"
  belongs_to :actor, class_name: "User"
  belongs_to :post
  belongs_to :comment, optional: true

  validates :action, presence: true, inclusion: { in: %w[liked commented] }

  scope :recent, -> { order(created_at: :desc) }
  scope :unread, -> { where(read_at: nil) }

  def unread?
    read_at.blank?
  end
end
