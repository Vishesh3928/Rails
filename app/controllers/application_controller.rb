class ApplicationController < ActionController::API
  include ActionController::Cookies

  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  def require_login
    render json: { error: "Not authenticated" }, status: :unauthorized unless current_user
  end
end
