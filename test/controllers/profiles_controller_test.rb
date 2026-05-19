require "test_helper"

class ProfilesControllerTest < ActionDispatch::IntegrationTest
  test "signed in user should see profile" do
    sign_in users(:one)

    get profile_url

    assert_response :success
    assert_select "h1", "First User"
    assert_select ".profile-details-panel", text: /one@example.com/
  end

  test "signed in user should update profile details" do
    sign_in users(:one)

    patch profile_url, params: {
      user: {
        name: "Updated Name",
        address: "Kathmandu",
        contact_number: "9800000000",
        gender: "Prefer not to say",
        bio: "Writing about Rails."
      }
    }

    assert_redirected_to profile_url
    assert_equal "Updated Name", users(:one).reload.name
  end
end
