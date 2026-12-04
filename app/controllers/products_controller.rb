class ProductsController < ApplicationController
  include(CurrentCart)
  include(CheckLoggedIn)

  before_action(:set_cart)
  before_action(:check_admin, except: %i[ show ])
  before_action(:check_logged_in, only: %i[ show ])
  before_action :set_product, only: %i[ show edit update destroy image ]

  # GET /products or /products.json
  def index
    @products = Product.all
  end

  # GET /products/1 or /products/1.json
  def show
    @admin = User.find(session[:user]).admin
  end

  # GET /products/new
  def new
    @product = Product.new
  end

  # GET /products/1/edit
  def edit
  end

  # POST /products or /products.json
  def create
    @product = Product.new(product_params)

    if params[:product][:image]
      @product.image_data = params[:product][:image].read
      @product.image_type = params[:product][:image].content_type
    end

    respond_to do |format|
      if @product.save
        format.html { redirect_to @product, notice: "Product was successfully created." }
        format.json { render :show, status: :created, location: @product }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @product.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /products/1 or /products/1.json
  def update

    if params[:product][:image]
      @product.image_data = params[:product][:image].read
      @product.image_type = params[:product][:image].content_type
    end

    respond_to do |format|
      if @product.update(product_params)
        format.html { redirect_to @product, notice: "Product was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @product }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @product.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /products/1 or /products/1.json
  def destroy
    @product.destroy!

    respond_to do |format|
      format.html { redirect_to products_path, notice: "Product was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def image

    puts "creating image"
    @product.reload
    send_data(
      @product.image_data,
      type: @product.image_type,
      disposition: 'inline'
    )
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_product
      @product = Product.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def product_params
      params.expect(product: [ :name, :description, :price ])
    end
end
