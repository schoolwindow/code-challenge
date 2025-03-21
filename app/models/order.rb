class Order < ApplicationRecord
  belongs_to :user
  belongs_to :product

  before_validation :set_total_price, on: :create

  private

  def set_total_price
    self.total_price = product.price * quantity.to_i
  end
end
