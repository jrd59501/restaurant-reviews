require "test_helper"

# Requirement 3: people who are not logged in can still read everything
class RestaurantsControllerTest < ActionDispatch::IntegrationTest
  test "anyone can see the home page" do
    get root_path
    assert_response :success
  end

  test "anyone can see the restaurant list" do
    get restaurants_path
    assert_response :success
  end

  test "anyone can see a restaurant and its reviews" do
    get restaurant_path(restaurants(:one))
    assert_response :success
    assert_match "Great brisket.", response.body
  end
end
