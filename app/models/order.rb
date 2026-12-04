class Order < ApplicationRecord
    has_many(:cartprods, dependent: :destroy)

    PAYTYPES = ["check", "credit card", "paypal", "Venmo"]

    validates(:name, :address, :email, presence: true)
    validates(:paytype, inclusion: PAYTYPES)

    def add_items_from_cart(cart_obj)
        cart_obj.cartprods.each do |item|
            puts ("Cart Item #{item.id} |#{self.id}|")
            item.cart_id = nil
            item.order_id = self.id
            item.save
        end
    end
end
