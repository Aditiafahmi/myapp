class UsersController < ApplicationController
  before_action :authenticate_api_key!

  def index
    @users = User.all
    render :index, formats: :json, status: :ok
  end

  def create
    @user = User.new(user_params)
    if @user.save
      render :create, formats: :json, status: :created
    else
      render json: { errors: @user.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def destroy
    @user = User.find(params[:id])
    @user.destroy
    render json: { message: "User unsubscribed" }, status: :ok
  end

  private 

  def user_params
    params.permit(:email)
  end
end
