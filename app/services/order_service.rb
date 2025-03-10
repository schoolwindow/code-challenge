class OrderService
  def self.create(user, product_id, quantity)
    product = Product.find_by(id: product_id)
    return { error: "Product not found" } unless product

    order = Order.new(
      user: user,
      product: product,
      quantity: quantity.to_i,
      total_price: product.price * quantity.to_i
    )

    if order.save
      NotificationMailer.order_confirmation(order).deliver_now
      { success: true, order: order }
    else
      { error: order.errors.full_messages }
    end
  end
end
