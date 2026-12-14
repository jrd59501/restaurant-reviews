class Restaurant < ApplicationRecord
  has_many :reviews, dependent: :destroy

  validates :name, presence: true

  def average_rating
    return nil if reviews.empty?

    ratings = reviews.map(&:rating)
    (ratings.sum.to_f / ratings.size).round(1)
  end
end
