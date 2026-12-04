class Product < ApplicationRecord
    before_destroy(:make_sure_no_cartprods)

    has_many(:reviews, dependent: :destroy)
    has_many(:cartprods, dependent: :destroy)

    validates(:name, :description, :image_data, :image_type, presence: true)
    validates(:price, numericality: {greater_than_or_equal_to: 0.01})
    validates(:name, uniqueness: true)
    # validates(:image, format: {with: %r{\.(jpg|gif|png)\Z}i, message: 'files must be jpg/gif/png'})

    def make_sure_no_cartprods
        if self.cartprods.empty?
            return true
        else
            return false
        end
    end

    def avg_rating
        return Review.where(product_id: self.id).average(:rating).round(2)
    end

end
