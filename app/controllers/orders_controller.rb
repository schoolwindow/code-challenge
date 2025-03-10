class OrdersController < ApplicationController
  before_action :find_or_create_user, only: :create

  def create
    product = Product.find_by(id: params[:product_id])
    return render_error("Product not found", :not_found) unless product

    order = @user.orders.new(order_params.merge(total_price: calculate_total_price(product)))

    if order.save
      NotificationMailer.order_confirmation(order).deliver_later
      render json: { message: "Order placed successfully" }, status: :created
    else
      render_error(order.errors.full_messages, :unprocessable_entity)
    end
  end

  private

  def find_or_create_user
    @user = User.find_or_initialize_by(email: params[:email].downcase)
    return if @user.persisted?

    @user.name = params[:name]
    if @user.save
      NotificationMailer.welcome_email(@user).deliver_later
    else
      render_error(@user.errors.full_messages, :unprocessable_entity)
    end
  end

  def order_params
    params.permit(:product_id, :quantity)
  end

  def calculate_total_price(product)
    product.price * params[:quantity].to_i
  end

  def render_error(message, status)
    render json: { error: message }, status: status
  end
end
