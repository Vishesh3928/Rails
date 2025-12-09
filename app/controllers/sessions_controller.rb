class SessionsController < ApplicationController
  def new
  end

  def create
    user = User.find_by(email: params[:email])

      if user&.authenticate(params[:password])
        session[:user_id] = user.id # session is inbbuilt functionality provided by actioncontroller
        render json: { message: "Logged in successfully!", user: user }, status: :ok
      else
        render json: { error: "Invalid email or password" }, status: :unauthorized
      end
  end

  def destroy
    session.delete(:user_id)
    render json: { message: "Logged out successfully!" }, status: :ok
  end
end
