require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "should not save user without password" do
    user = User.new(email_address: "test@example.com")
    assert_not user.save
    assert_includes user.errors[:password], "can't be blank"
  end

  test "should save user with email and password" do
    user = User.new(email_address: "test@example.com", password: "password123")
    assert user.save
  end

  test "should have many sessions" do
    user = User.create!(email_address: "test@example.com", password: "password123")
    assert_respond_to user, :sessions
    assert_kind_of ActiveRecord::Associations::CollectionProxy, user.sessions
  end

  test "should normalize email address" do
    user = User.create!(email_address: "  TEST@EXAMPLE.COM  ", password: "password123")
    assert_equal "test@example.com", user.email_address
  end

  test "should authenticate with correct password" do
    user = User.create!(email_address: "test@example.com", password: "password123")
    assert user.authenticate("password123")
  end

  test "should not authenticate with incorrect password" do
    user = User.create!(email_address: "test@example.com", password: "password123")
    assert_not user.authenticate("wrongpassword")
  end

  test "should destroy associated sessions when user is destroyed" do
    user = User.create!(email_address: "test@example.com", password: "password123")
    session = user.sessions.create!
    user_id = user.id
    session_id = session.id

    user.destroy

    assert_nil User.find_by(id: user_id)
    assert_nil Session.find_by(id: session_id)
  end
end
