class AddImageToProducts < ActiveRecord::Migration[8.1]
  def change
    add_column :products, :image_data, :binary
    add_column :products, :image_type, :string
  end
end
