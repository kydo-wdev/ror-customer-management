
require "test_helper"

class CustomersControllerTest < ActionDispatch::IntegrationTest
  def setup
    @customer = Customer.create!(
      first_name: "Test",
      last_name: "User",
      date_of_birth: Date.today,
      phone_number: "09123456789"
    )
  end

  test "should get index" do
    get customers_url
    assert_response :success
  end

  test "should get new" do
    get new_customer_url
    assert_response :success
  end

  test "should create customer" do
    assert_difference("Customer.count") do
      post customers_url, params: { customer: { date_of_birth: Date.today, first_name: "New", last_name: "Customer", phone_number: "09998887777" } }
    end
    created_customer = Customer.last
  assert_response :redirect
  end

  test "should show customer" do
    get customer_url(@customer)
    assert_response :success
  end

  test "should get edit" do
    get edit_customer_url(@customer)
    assert_response :success
  end

  test "should update customer" do
    patch customer_url(@customer), params: { customer: { date_of_birth: Date.today, first_name: "Updated", last_name: "Customer", phone_number: "09998887777" } }
    assert_redirected_to customer_url(@customer)
  end

  test "should destroy customer" do
    assert_difference("Customer.count", -1) do
      delete customer_url(@customer)
    end
    assert_redirected_to customers_url
  end
end
