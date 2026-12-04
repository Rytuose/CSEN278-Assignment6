class CartprodsController < ApplicationController
  include(CurrentCart)
  include(CheckLoggedIn)

  before_action(:check_logged_in)
  before_action(:set_cart)
  before_action :set_cartprod, only: %i[ show edit update destroy ]

  # GET /cartprods or /cartprods.json
  def index
    @cartprods = Cartprod.all
  end

  # GET /cartprods/1 or /cartprods/1.json
  def show
  end

  # GET /cartprods/new
  def new
    @cartprod = Cartprod.new
  end

  # GET /cartprods/1/edit
  def edit
  end

  # POST /cartprods or /cartprods.json
  def create
    
    @cartprod = @cart.insert_row_to_cartprods(params[:product_id])

    respond_to do |format|
      if @cartprod.save
        format.html { redirect_to request.referer, notice: "Cartprod was successfully created." }
        format.json { render :show, status: :created, location: @cartprod }
        format.js
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @cartprod.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /cartprods/1 or /cartprods/1.json
  def update
    respond_to do |format|
      if @cartprod.update(cartprod_params)
        format.html { redirect_to @cartprod, notice: "Cartprod was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @cartprod }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @cartprod.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /cartprods/1 or /cartprods/1.json
  def destroy
    @cart.destroy
    session[:cart_id] = nil

    respond_to do |format|
      format.html { redirect_to cartprods_path, notice: "Cartprod was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_cartprod
      @cartprod = Cartprod.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def cartprod_params
      params.expect(cartprod: [ :cart_id, :product_id ])
    end
end
