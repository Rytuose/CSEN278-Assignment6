class ShopperController < ApplicationController

  include(CurrentCart)
  include(CheckLoggedIn)

  before_action(:check_logged_in)
  before_action(:set_cart)

  def index
    @allproducts = Product.order(:name)

    if params[:q].present?
      @allproducts = Product.where("name LIKE ?", "%#{params[:q]}%").order(name: :asc)
    end 
  end
end
