require "test_helper"

class SubscriberTest < ActiveSupport::TestCase
  test "subscriber should belong to a product" do
    product = Product.create!(inventory_count: 10)
    subscriber = Subscriber.create!(product: product)
    assert_respond_to subscriber, :product
  end
end
