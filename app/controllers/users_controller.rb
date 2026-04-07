class UsersController < ApplicationController
  before_action :authenticate_api_key!

  def authenticate_api_key!
    header_key = request.headers["X-API-KEY"] == ENV['API_KEY']
    render json: { error: "Unauthorized" }, status: :unauthorized unless header_key
  end

  def index
    render json: User.all, status: :ok
  end

  def create
    user =User.new(user_params)
    if user.save
      render json: user, status: :created
    else
      render json: { errors: user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  # def destroy
  #   user =User.find(params[:id])
  #   user.destroy
  #   render json: { message: "User unsubscribed successfully" }, status: :ok
  # end

  private 

  def user_params
    params.permit(:email)
  end
end
