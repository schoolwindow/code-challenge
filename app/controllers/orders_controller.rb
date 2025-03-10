class OrdersController < ApplicationController
  before_action :validate_params, only: [ :create ]

  def create
    result = OrderService.create(@user, params[:product_id], params[:quantity])

    if result[:success]
      render json: { message: "Order placed successfully" }, status: :created
    else
      render json: { error: result[:error] }, status: :unprocessable_entity
    end
  end

  private

  def validate_params
    unless params[:email].present? && params[:product_id].present? && params[:quantity].present?
      render json: { error: "Missing required parameters" }, status: :unprocessable_entity
    end
  end
end
