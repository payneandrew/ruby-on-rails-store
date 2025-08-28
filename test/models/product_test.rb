require "test_helper"

class ProductTest < ActiveSupport::TestCase
  test "should not save a product without inventory_count" do
    product = Product.new()
    assert_not product.save
  end

  test "should save product with inventory count" do
    product = Product.new(inventory_count: 10)
    assert product.save
  end

  test "should have many subscribers" do
        product = Product.create!(inventory_count: 10)
        assert_respond_to product, :subscribers
        assert_kind_of ActiveRecord::Associations::CollectionProxy, product.subscribers
  end
end
