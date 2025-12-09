class UsersController < ApplicationController
  def new
  end

  def create
    binding.pry
    # params = request.params
    user_params = {email: params[:email], password: params[:password]}
    @user = User.new(user_params)
    @user.save!
  end

  def destroy
  end

  def show
    users = User.all
    render json: { users: users }
  end  
end