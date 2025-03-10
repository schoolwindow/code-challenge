class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  before_action :find_or_create_user

  private

  def find_or_create_user
    return if params[:email].blank?

    @user = UserService.find_or_create(params[:name], params[:email])
  rescue ActiveRecord::RecordInvalid => e
    Rails.logger.error("User creation failed: #{e.message}")
    render json: { error: "User creation failed" }, status: :unprocessable_entity
  end
end
