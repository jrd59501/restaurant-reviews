require "test_helper"

class ReviewTest < ActiveSupport::TestCase
  test "rating has to be between 1 and 5" do
    review = Review.new(restaurant: restaurants(:one), user: users(:one), body: "Fine.", rating: 6)
    assert_not review.valid?
  end

  test "review needs text" do
    review = Review.new(restaurant: restaurants(:one), user: users(:one), body: "", rating: 4)
    assert_not review.valid?
  end
end
