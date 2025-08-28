require 'rails_helper'

RSpec.describe ProductsController, type: :controller do
  describe "GET #show" do
    it "returns the product data" do
      product = Product.create!(name: "Test Product", inventory_count: 10)
      get :show, params: { id: product.id }

      expect(response).to have_http_status(:ok)
      expect(assigns(:product)).to eq(product)
    end

    it "returns 404 for non-existent product" do
      expect {
        get :show, params: { id: "invalid" }
      }.to raise_error(ActiveRecord::RecordNotFound)
    end
  end

  describe "POST #create" do
    it "creates a valid product" do
      product = Product.create!(name: "Test Product", inventory_count: 10)
      expect(product).to be_valid
    end
  end
  describe "PATCH #update" do
    it "updates product correctly" do
      user = User.create!(email_address: "test@example.com", password: "password123")
      session = user.sessions.create!
      cookies.signed[:session_id] = session.id

      product = Product.create!(name: "Test Product", inventory_count: 10)
      patch :update, params: { id: product.id, product: { name: "New Product" } }
      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(product_path(product))
      product.reload
      expect(product.name).to eq("New Product")
    end
  end

  describe "DELETE #destroy" do
    it "correctly deletes a product" do
      user = User.create!(email_address: "test@example.com", password: "password123")
      session = user.sessions.create!
      cookies.signed[:session_id] = session.id

      product = Product.create!(name: "Test Product", inventory_count: 10)
      product_id = product.id

      delete :destroy, params: { id: product.id }

      expect(response).to have_http_status(:found)
      expect(response).to redirect_to(products_path)
      expect(Product.find_by(id: product_id)).to be_nil
    end
  end


end