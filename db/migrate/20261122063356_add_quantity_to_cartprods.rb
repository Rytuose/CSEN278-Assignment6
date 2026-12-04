class AddQuantityToCartprods < ActiveRecord::Migration[8.1]
  def change
    add_column :cartprods, :quantity, :integer, default: 1
  end
end
