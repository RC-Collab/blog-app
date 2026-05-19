require "test_helper"

class PostsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get posts_url
    assert_response :success
  end

  test "should get show" do
    get post_url(posts(:one))
    assert_response :success
  end

  test "should redirect guest from new" do
    get new_post_url
    assert_redirected_to new_user_session_url
  end

  test "signed in user should get new" do
    sign_in users(:one)
    get new_post_url
    assert_response :success
  end

  test "signed in user should create post" do
    sign_in users(:one)

    assert_difference("Post.count", 1) do
      post posts_url, params: { post: { title: "A new post", body: "This post has enough content." } }
    end

    assert_redirected_to post_url(Post.order(:created_at).last)
  end

  test "owner should get edit" do
    sign_in users(:one)
    get edit_post_url(posts(:one))
    assert_response :success
  end

  test "owner should update post" do
    sign_in users(:one)
    patch post_url(posts(:one)), params: { post: { title: "Updated title", body: "Updated body content." } }

    assert_redirected_to post_url(posts(:one))
    assert_equal "Updated title", posts(:one).reload.title
  end

  test "owner should destroy post" do
    sign_in users(:one)

    assert_difference("Post.count", -1) do
      delete post_url(posts(:one))
    end

    assert_redirected_to profile_url
  end
end
