require "test_helper"

class ImagesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @image = images(:one)
  end

  test "should get index" do
    get images_url
    assert_response :success
  end

  test "should get new" do
    get new_image_url
    assert_response :success
  end

  test "should create image" do
    assert_difference("Image.count") do
      post images_url, params: { image: { active: @image.active, folder_id: @image.folder_id, title: @image.title } }
    end

    assert_redirected_to image_url(Image.order(:created_at).last)
  end

  test "should not create image without title" do
    assert_no_difference("Image.count") do
      post images_url, params: { image: { active: @image.active, folder_id: @image.folder_id, title: "" } }
    end

    assert_response :unprocessable_entity
  end

  test "should show image" do
    get image_url(@image)
    assert_response :success
  end

  test "should get edit" do
    get edit_image_url(@image)
    assert_response :success
  end

  test "should update image" do
    patch image_url(@image), params: { image: { active: @image.active, folder_id: @image.folder_id, title: @image.title } }
    assert_redirected_to image_url(@image)
  end

  test "should not update image without title" do
    patch image_url(@image), params: { image: { active: @image.active, folder_id: @image.folder_id, title: "" } }
    assert_response :unprocessable_entity
  end

  test "should destroy image" do
    assert_difference("Image.count", -1) do
      delete image_url(@image)
    end

    assert_redirected_to images_url
  end
end
