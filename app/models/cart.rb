class Cart < ApplicationRecord
    has_many(:cartprods, dependent: :destroy)

    def insert_row_to_cartprods(pid)
        item = self.cartprods.find_by(product_id: pid)
        if item
            item.quantity += 1
        else
            item = self.cartprods.build(product_id: pid)
        end
        item
    end

    def total_price()
        self.cartprods.to_a.sum do |item|
            item.item_total_price
        end
    end
end
