require "test_helper"

class CommentsControllerTest < ActionDispatch::IntegrationTest
  test "signed in user should create comment" do
    sign_in users(:one)

    assert_difference("Comment.count", 1) do
      post post_comments_url(posts(:one)), params: { comment: { content: "Nice post." } }
    end

    assert_redirected_to post_url(posts(:one))
  end

  test "comment owner should destroy comment" do
    sign_in users(:one)

    assert_difference("Comment.count", -1) do
      delete post_comment_url(posts(:one), comments(:one))
    end

    assert_redirected_to post_url(posts(:one))
  end

  test "other user should not destroy comment" do
    sign_in users(:two)

    assert_no_difference("Comment.count") do
      delete post_comment_url(posts(:one), comments(:one))
    end

    assert_redirected_to post_url(posts(:one))
  end
end
