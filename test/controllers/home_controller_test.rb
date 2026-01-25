require "test_helper"

class HomeControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get root_url
    assert_response :success
  end

  test "should connect wallet with valid address" do
    post connect_wallet_url, params: { wallet_address: "0x1234567890123456789012345678901234567890" }, 
                             as: :json
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert json_response["success"]
    assert_equal "0x1234567890123456789012345678901234567890", json_response["wallet_address"]
  end

  test "should not connect wallet without address" do
    post connect_wallet_url, params: {}, as: :json
    assert_response :unprocessable_entity
    
    json_response = JSON.parse(response.body)
    assert_not json_response["success"]
    assert json_response["error"].present?
  end

  test "should disconnect wallet" do
    # First connect
    post connect_wallet_url, params: { wallet_address: "0x1234567890123456789012345678901234567890" }, 
                             as: :json
    
    # Then disconnect
    post disconnect_wallet_url, as: :json
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert json_response["success"]
  end

  test "should get wallet status when not connected" do
    get wallet_status_url
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert_not json_response["connected"]
    assert_nil json_response["wallet_address"]
  end

  test "should get wallet status when connected" do
    # First connect
    post connect_wallet_url, params: { wallet_address: "0x1234567890123456789012345678901234567890" }, 
                             as: :json
    
    # Check status
    get wallet_status_url
    assert_response :success
    
    json_response = JSON.parse(response.body)
    assert json_response["connected"]
    assert_equal "0x1234567890123456789012345678901234567890", json_response["wallet_address"]
  end
end
