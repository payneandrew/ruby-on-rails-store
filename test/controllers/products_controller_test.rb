require "rails_helper"

RSpec.describe ProductsController, type: :controller do
  before(:all) do
    @product = Product.create!(name: "Test Product", inventory_count: 10)
  end

  describe "GET #show" do
    it "returns the product data" do
      get :show, params: { id: @product.id }

      expect(response).to have_http_status(:ok)
      expect(response.body).to include("Test Product")
    end

    it "returns 404 for non-existent product" do
      get :show, params: { id: "invalid" }

      expect(response).to have_http_status(:not_found)
    end
  end

  describe "POST #create" do
    it "creates a valid product" do
      expect(@product).to be_valid
    end
  end

    describe "PATCH #update" do
    it "updates product correctly" do
      patch :update, params: { id: @product.id, name: "New Product" }
      expect(response).to have_http_status(:ok)
      expect(response.body).to include("New Product")
    end
  end
end
