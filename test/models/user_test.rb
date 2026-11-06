require "test_helper"

class UserTest < ActiveSupport::TestCase
  test "fixtures load with roles" do
    assert users(:admin).has_role?(:admin)
    assert_not users(:member).has_role?(:admin)
  end
end
