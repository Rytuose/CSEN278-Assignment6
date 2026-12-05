class ReviewsController < ApplicationController
  include(CheckLoggedIn)

  before_action(:check_logged_in)

  before_action :set_review, only: %i[ show edit update destroy ]

  # GET /reviews or /reviews.json
  def index
    @reviews = Review.all
  end

  # GET /reviews/1 or /reviews/1.json
  def show
  end

  # GET /reviews/new
  def new
    if !params[:product_id]
      redirect_to(shopper_url, notice: "No product to review")
      return
    end
    @review = Review.new
  end

  # GET /reviews/1/edit
  def edit
  end

  # POST /reviews or /reviews.json
  def create
    @review = Review.new(review_params)
    @review.user_id = session[:user]
    @review.product_id = params[:review][:product_id]
    @product = Product.find(params[:review][:product_id])
    params[:product_id] = params[:review][:product_id]

    respond_to do |format|
      if @review.save
        format.html { redirect_to @product, notice: "Review was successfully created." }
        format.json { render :show, status: :created, location: @review }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @review.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /reviews/1 or /reviews/1.json
  def update
    @product = Product.find(@review.product_id)
    respond_to do |format|
      if @review.update(review_params)
        format.html { redirect_to @product, notice: "Review was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @review }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @review.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /reviews/1 or /reviews/1.json
  def destroy
    @product = Product.find(@review.product_id)
    @review.destroy!

    respond_to do |format|
      format.html { redirect_to @product, notice: "Review was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_review
      @review = Review.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def review_params
      params.expect(review: [ :rating, :comment ])
    end
end
