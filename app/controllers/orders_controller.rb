class OrdersController < ApplicationController
  def create
    user = UserService.find_or_create_user(params[:name], params[:email])
    order = build_order(user)

    if order.save
      send_order_confirmation(order)
      render json: { message: "Order placed successfully" }, status: :created
    else
      render json: { error: order.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def build_order(user)
    product = Product.find(params[:product_id])
    Order.new(
      user: user,
      product: product,
      quantity: params[:quantity]
    )
  end

  def send_order_confirmation(order)
    NotificationMailer.order_confirmation(order).deliver_now
  end
end
