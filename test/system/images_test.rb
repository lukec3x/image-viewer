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

    check "Active" if @image.active
    fill_in "Folder", with: @image.folder_id
    fill_in "Title", with: @image.title
    click_on "Create Image"

    assert_text "Image was successfully created"
    click_on "Back"
  end

  test "should update Image" do
    visit image_url(@image)
    click_on "Edit this image", match: :first

    check "Active" if @image.active
    fill_in "Folder", with: @image.folder_id
    fill_in "Title", with: @image.title
    click_on "Update Image"

    assert_text "Image was successfully updated"
    click_on "Back"
  end

  test "should destroy Image" do
    visit image_url(@image)
    click_on "Destroy this image", match: :first

    assert_text "Image was successfully destroyed"
  end
end
