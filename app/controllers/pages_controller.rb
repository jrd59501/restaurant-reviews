class PagesController < ApplicationController
  allow_unauthenticated_access

  def home
    restaurants = Restaurant.includes(:reviews).to_a

    @top_rated = restaurants.sort_by { |r| -(r.average_rating || 0) }.first(3)
    @mosaic = restaurants.select { |r| r.image.present? }.first(4)
    @latest_reviews = Review.includes(:user, :restaurant).order(created_at: :desc).limit(4)
    @restaurant_count = restaurants.size
    @review_count = Review.count
  end
end
