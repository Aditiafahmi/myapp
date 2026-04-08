class ApplicationController < ActionController::Base
  protect_from_forgery with: :null_session

  private

  def authenticate_api_key!
    provided_key = request.headers["X-API-KEY"] || request.env["HTTP_X_API_KEY"]
    render json: { error: "Unauthorized" }, status: :unauthorized unless provided_key == ENV['API_KEY']
  end
end
