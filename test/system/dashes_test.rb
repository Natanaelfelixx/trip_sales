require "application_system_test_case"

class DashesTest < ApplicationSystemTestCase
  setup do
    @dash = dashes(:one)
  end

  test "visiting the index" do
    visit dashes_url
    assert_selector "h1", text: "Dashes"
  end

  test "should create dash" do
    visit dashes_url
    click_on "New dash"

    fill_in "Company", with: @dash.company_id
    click_on "Create Dash"

    assert_text "Dash was successfully created"
    click_on "Back"
  end

  test "should update Dash" do
    visit dash_url(@dash)
    click_on "Edit this dash", match: :first

    fill_in "Company", with: @dash.company_id
    click_on "Update Dash"

    assert_text "Dash was successfully updated"
    click_on "Back"
  end

  test "should destroy Dash" do
    visit dash_url(@dash)
    accept_confirm { click_on "Destroy this dash", match: :first }

    assert_text "Dash was successfully destroyed"
  end
end
