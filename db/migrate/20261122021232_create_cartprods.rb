class CreateCartprods < ActiveRecord::Migration[8.1]
  def change
    create_table :cartprods do |t|
      t.references :cart, foreign_key: true
      t.references :product, null: false, foreign_key: true

      t.timestamps
    end
  end
end
