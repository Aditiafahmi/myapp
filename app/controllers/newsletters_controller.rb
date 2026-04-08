class NewslettersController < ApplicationController
  before_action :authenticate_api_key!

  def create
    @newsletter = Newsletter.new(newsletter_params)
    if @newsletter.save
      render :create, formats: :json, status: :created
    else
      render json: { errors: @newsletter.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def send_newsletter
    @newsletter = Newsletter.find(params[:id])
    @newsletter.update(status: :queued)
    
    @newsletter.delay.update(status: :sent)
    
    render json: { message: "Newsletter queued" }, status: :accepted
  end

  private

  def newsletter_params
    params.permit(:subject, :body)
  end
end
