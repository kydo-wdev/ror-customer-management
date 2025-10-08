
require "test_helper"

class CustomerTest < ActiveSupport::TestCase
  def setup
    @customer = Customer.new(
      first_name: "Juan",
      last_name: "Dela Cruz",
      date_of_birth: Date.today,
      phone_number: "09123456789"
    )
  end

  test "valid customer" do
    assert @customer.valid?
  end

  test "invalid without first_name" do
    @customer.first_name = nil
    assert_not @customer.valid?
  end

  test "invalid without last_name" do
    @customer.last_name = nil
    assert_not @customer.valid?
  end

  test "invalid without date_of_birth" do
    @customer.date_of_birth = nil
    assert_not @customer.valid?
  end

  test "invalid without phone_number" do
    @customer.phone_number = nil
    assert_not @customer.valid?
  end

  test "invalid with non-date date_of_birth" do
    @customer.date_of_birth = "not-a-date"
    assert_not @customer.valid?
  end
end
