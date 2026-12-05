class Review < ApplicationRecord
  belongs_to :user
  belongs_to :product

  validates(:rating, presence: true)
  validates(:rating, inclusion: { in: 1..5, message: "needs to be between 1 to 5" })
end
