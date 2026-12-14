require "test_helper"

# Requirements 1 and 2: you must log in to write, edit, or delete,
# and you can only change your own reviews
class ReviewsControllerTest < ActionDispatch::IntegrationTest
  test "logged out users get sent to the login page" do
    get new_restaurant_review_path(restaurants(:one))
    assert_redirected_to new_session_path
  end

  test "logged in user can add a review" do
    sign_in_as(users(:one))

    assert_difference("Review.count", 1) do
      post restaurant_reviews_path(restaurants(:two)), params: { review: { rating: 5, body: "Loved it." } }
    end

    assert_redirected_to restaurant_path(restaurants(:two))
  end

  test "user can edit their own review" do
    sign_in_as(users(:one))

    patch restaurant_review_path(restaurants(:one), reviews(:one)), params: { review: { body: "Even better the second time." } }

    assert_equal "Even better the second time.", reviews(:one).reload.body
  end

  test "user can delete their own review" do
    sign_in_as(users(:one))

    assert_difference("Review.count", -1) do
      delete restaurant_review_path(restaurants(:one), reviews(:one))
    end
  end

  test "user cannot delete someone else's review" do
    sign_in_as(users(:one))

    assert_no_difference("Review.count") do
      delete restaurant_review_path(restaurants(:two), reviews(:two))
    end

    assert_response :not_found
  end
end
