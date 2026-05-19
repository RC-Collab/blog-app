module ApplicationHelper
  include Pagy::Frontend

  def avatar_for(user, size: 44, class_name: "avatar")
    content_tag(:span, user.display_name.first.to_s.upcase, class: "#{class_name} avatar--initial", style: "width: #{size}px; height: #{size}px;")
  end

  def post_preview(post, length: 180)
    truncate(post.body.to_plain_text.squish, length: length)
  end

  def notification_text(notification)
    "#{notification.actor.display_name} #{notification.action == "liked" ? "liked" : "commented on"} your post"
  end
end
