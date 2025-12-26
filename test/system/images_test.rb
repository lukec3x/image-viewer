require "application_system_test_case"

class ImagesTest < ApplicationSystemTestCase
  setup do
    @image = images(:one)
    @folder = folders(:one)
  end

  test "images index route should not exist" do
    visit "/images"
    assert_text "No route matches"
  end

  test "should create image from folder page" do
    visit home_url(@folder)
    click_on "New Image"

    fill_in "Title", with: "New Test Image"
    select @folder.name, from: "Folder"
    check "Active"
    click_on "Save Image"

    assert_text "Image was successfully created"
    click_on "Back"
  end

  test "should update Image" do
    visit image_url(@image)
    click_on "Edit", match: :first

    fill_in "Title", with: "Updated Title"
    select @folder.name, from: "Folder"
    check "Active"
    click_on "Save Image"

    assert_text "Image was successfully updated"
    click_on "Back"
  end

  test "should destroy Image" do
    visit image_url(@image)
    accept_confirm do
      click_on "Delete", match: :first
    end

    assert_text "Image was successfully destroyed"
  end
end
