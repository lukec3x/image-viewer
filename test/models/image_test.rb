require "test_helper"

class ImageTest < ActiveSupport::TestCase
  # Validations
  test "should be valid with valid attributes" do
    folder = folders(:one)
    image = Image.new(title: "test.jpg", folder: folder, active: true)
    assert image.valid?
  end

  test "should require title" do
    folder = folders(:one)
    image = Image.new(title: nil, folder: folder)
    assert_not image.valid?
    assert_includes image.errors[:title], "can't be blank"
  end

  test "should not be valid with blank title" do
    folder = folders(:one)
    image = Image.new(title: "", folder: folder)
    assert_not image.valid?
  end

  test "should require folder" do
    image = Image.new(title: "test.jpg", folder: nil)
    assert_not image.valid?
    assert_includes image.errors[:folder], "must exist"
  end

  # Associations
  test "should belong to folder" do
    image = images(:one)
    assert_respond_to image, :folder
    assert_instance_of Folder, image.folder
  end

  # Scopes
  test "active scope returns only active images" do
    active_images = Image.active
    assert active_images.all?(&:active)
  end

  test "active scope excludes inactive images" do
    inactive_image = images(:two)
    assert_not Image.active.include?(inactive_image)
  end

  test "active scope includes active images" do
    active_image = images(:one)
    assert Image.active.include?(active_image)
  end

  # Class methods
  test "random returns active images in random order" do
    random_images = Image.random
    assert random_images.all?(&:active)
  end

  test "random excludes inactive images" do
    inactive_image = images(:two)
    random_images = Image.random
    assert_not random_images.include?(inactive_image)
  end

  test "path_for returns correct path" do
    ENV["NGINX_IMAGE_URL"] = "http://localhost:8080"
    image = images(:one)

    expected_path = "http://localhost:8080/#{image.folder.name}/#{image.title}"
    assert_equal expected_path, Image.path_for(image)
  end

  # Default values
  test "active should default to true" do
    folder = folders(:one)
    image = Image.create!(title: "new_image.jpg", folder: folder)
    assert image.active
  end
end
