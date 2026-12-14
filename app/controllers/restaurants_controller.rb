class RestaurantsController < ApplicationController
  allow_unauthenticated_access only: [:index, :show]

  def index
    @restaurants = Restaurant.includes(:reviews).order(:name)
  end

  def show
    @restaurant = Restaurant.find(params[:id])
    @reviews = @restaurant.reviews.includes(:user).order(created_at: :desc)
  end
end
