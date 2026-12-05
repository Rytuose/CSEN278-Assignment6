class OrdersController < ApplicationController

  include (CurrentCart)
  include(CheckLoggedIn)

  before_action(:check_logged_in)
  before_action(:set_cart)
  before_action :set_order, only: %i[ show edit update destroy ]

  # GET /orders or /orders.json
  def index
    @user = User.find(session[:user])
    if @user.admin
      @admin = true
      @orders = Order.all
    else
      @admin = false
      @orders = Order.where(user_id: session[:user])
    end
  end

  # GET /orders/1 or /orders/1.json
  def show
    if @order.user_id != session[:user] and !User.find(session[:user]).admin
      redirect_to(orders_url, notice: "You are not authorized to view this order.")
    end
  end

  # GET /orders/new
  def new
    if @cart.cartprods.empty?
      redirect_to(shopper_url, notice: "Your cart is empty")
      return
    end
    @order = Order.new
  end

  # GET /orders/1/edit
  def edit
  end

  # POST /orders or /orders.json
  def create
    @order = Order.new(order_params)
    @order.user_id = session[:user]

    
    if !@order.save
      respond_to do |format|
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @order.errors, status: :unprocessable_content }  
      end
      return
    end

    @order.add_items_from_cart(@cart)

    #@cart.destroy!

    respond_to do |format|
      if @order.save
        format.html { redirect_to @order, notice: "Order was successfully created." }
        format.json { render :show, status: :created, location: @order }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @order.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /orders/1 or /orders/1.json
  def update
    respond_to do |format|
      if @order.update(order_params)
        format.html { redirect_to @order, notice: "Order was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @order }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @order.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /orders/1 or /orders/1.json
  def destroy
    @order.destroy!

    respond_to do |format|
      format.html { redirect_to orders_path, notice: "Order was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_order
      @order = Order.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def order_params
      params.expect(order: [ :name, :address, :email, :paytype ])
    end
end
