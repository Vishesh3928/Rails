class UsersController < ApplicationController
  before_action :require_login, only: [:show]

  def new
  end

  def create
    binding.pry
    # params = request.params
    # user_params = {email: params[:email], password: params[:password]}
    @user = User.new(user_params)
    if @user.save
      render json: { message: "User created successfully" }
    else
      render json: { message: "User not created" }
    end
  end

  def destroy
  end

  def show
    users = User.all
    render json: { users: users }
  end  

  private

  def user_params
    params.permit(:email, :password)
  end
end