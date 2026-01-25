require "application_system_test_case"

class MetamaskIntegrationTest < ApplicationSystemTestCase
  test "visiting the home page" do
    visit root_url
    
    assert_selector "h1", text: "POW Mining - MetaMask Integration"
    assert_selector "#connect-button", text: "เชื่อมต่อ MetaMask"
  end

  test "wallet section is displayed" do
    visit root_url
    
    assert_selector "#wallet-section"
    assert_selector "#wallet-status"
    assert_selector "#connect-button"
  end

  test "disconnect button is hidden by default" do
    visit root_url
    
    disconnect_button = find("#disconnect-button", visible: false)
    assert_not disconnect_button.visible?
  end

  test "account info is hidden by default" do
    visit root_url
    
    account_info = find("#account-info", visible: false)
    assert_not account_info.visible?
  end
end
