require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get home_index_url
    assert_response :success
  end

  test "should get show" do
    get home_url(folders(:one))
    assert_response :success
  end

  test "should get discover" do
    get discover_home_index_url
    assert_response :success
  end
end
