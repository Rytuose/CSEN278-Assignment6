class User < ApplicationRecord
    has_many(:orders, dependent: :destroy)
    has_many(:reviews, dependent: :destroy)
    validates(:username, presence: true, uniqueness: true)
    has_secure_password
end
