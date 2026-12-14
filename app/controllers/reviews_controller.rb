class ReviewsController < ApplicationController
  before_action :set_restaurant
  before_action :set_review, only: [:edit, :update, :destroy]
  rate_limit to: 20, within: 1.minute, only: [:create, :update]

  def new
    @review = @restaurant.reviews.new
  end

  def create
    @review = @restaurant.reviews.new(review_params)
    @review.user = Current.user

    if @review.save
      redirect_to @restaurant, notice: "Review added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @review.update(review_params)
      redirect_to @restaurant, notice: "Review updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @review.destroy
    redirect_to @restaurant, notice: "Review deleted.", status: :see_other
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
  end

  # Only finds reviews that belong to the logged in user
  def set_review
    @review = Current.user.reviews.find(params[:id])
  end

  def review_params
    params.require(:review).permit(:rating, :body)
  end
end
