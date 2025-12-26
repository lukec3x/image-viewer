require "test_helper"

class FolderTest < ActiveSupport::TestCase
  # Validations
  test "should be valid with valid attributes" do
    folder = Folder.new(name: "test_folder", active: true)
    assert folder.valid?
  end

  test "should require name" do
    folder = Folder.new(name: nil)
    assert_not folder.valid?
    assert_includes folder.errors[:name], "can't be blank"
  end

  test "should not be valid with blank name" do
    folder = Folder.new(name: "")
    assert_not folder.valid?
  end

  # Associations
  test "should have many images" do
    folder = folders(:one)
    assert_respond_to folder, :images
  end

  test "should destroy associated images when destroyed" do
    folder = folders(:one)
    images_count = folder.images.count

    assert images_count > 0, "Folder should have images for this test"

    assert_difference("Image.count", -images_count) do
      folder.destroy
    end
  end

  # Scopes
  test "active scope returns only active folders" do
    active_folders = Folder.active
    assert active_folders.all?(&:active)
  end

  test "active scope excludes inactive folders" do
    inactive_folder = folders(:two)
    assert_not Folder.active.include?(inactive_folder)
  end

  test "active scope includes active folders" do
    active_folder = folders(:one)
    assert Folder.active.include?(active_folder)
  end

  # Default values
  test "active should default to true" do
    folder = Folder.create!(name: "new_folder")
    assert folder.active
  end
end
