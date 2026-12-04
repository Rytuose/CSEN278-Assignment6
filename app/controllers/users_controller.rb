class UsersController < ApplicationController
  include(CurrentCart)

  before_action :check_login, except: [:logout]
  before_action :set_cart, only: %i[logout]
  before_action :set_user, only: %i[ show edit update destroy ]

  # GET /users or /users.json
  def index
    #@users = User.all
    if !@user
      puts "New User"
      @user = User.new
    end
  end

  # GET /users/1 or /users/1.json
  def show
  end

  # GET /users/new
  def new
    @user = User.new
  end

  # GET /users/1/edit
  def edit
  end

  # POST /users or /users.json
  def create
    #@user = User.new(user_params)

    puts("#{params}")
    puts("Users #{params[:user][:username]}")
    puts("Pass  #{params[:user][:password_digest]}")
    puts("Admin #{params[:user][:admin]}")

    @user = User.new(username:params[:user][:username], password:params[:user][:password_digest], admin:params[:user][:admin])

    respond_to do |format|
      if @user.save
        format.html { redirect_to users_path, notice: "User was successfully created." }
        format.json { render :show, status: :created, location: @user }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @user.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /users/1 or /users/1.json
  def update
    respond_to do |format|
      if @user.update(user_params)
        format.html { redirect_to @user, notice: "User was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @user }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @user.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy
    @user.destroy!

    respond_to do |format|
      format.html { redirect_to users_path, notice: "User was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  def login
    puts("Login")

    @user = User.new(username:params[:user][:username], password:params[:user][:password_digest])
    user = User.find_by(username: params[:user][:username])

    success = false
    if user and user.authenticate(params[:user][:password_digest])
      puts("success")
      success = true
      session[:user] = user.id
    else
      puts("Reached")
      @user.errors.add(:base, "Wrong username or password")
    end

    respond_to do |format|
      if success
          format.html { redirect_to users_path, notice: "Successfully logged in.", status: :see_other }
          format.json { head :no_content }
      else
          format.html { render :index, status: :unprocessable_content }
          format.json { render json: @user.errors, status: :unprocessable_content }
      end
    end
  end

  def logout
    puts "Logout"
    session[:user] = nil
    @cart.destroy!
    redirect_to root_path
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.expect(user: [ :username, :password_digest ])
    end

    def check_login
      if session[:user]
        redirect_to(shopper_url)
      end
    end
end
