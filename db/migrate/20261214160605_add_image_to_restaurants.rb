class AddImageToRestaurants < ActiveRecord::Migration[8.1]
  def change
    add_column :restaurants, :image, :string
  end
end
