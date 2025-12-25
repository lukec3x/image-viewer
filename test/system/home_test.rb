require "application_system_test_case"

class HomeTest < ApplicationSystemTestCase
  setup do
    @folder = folders(:one)
    @image = images(:one)
  end

  test "visiting the index" do
    visit root_url
    assert_selector "h1", text: "Minhas Pastas"
  end

  test "should display active folders on index" do
    visit root_url
    assert_text @folder.name
  end

  test "should navigate to folder show page" do
    visit root_url
    click_on @folder.name

    assert_selector "h1", text: @folder.name
    assert_text "imagens nesta pasta"
  end

  test "should display breadcrumb on folder show" do
    visit home_url(@folder)
    assert_link "Início"
    assert_text @folder.name
  end

  test "should display images in folder" do
    visit home_url(@folder)
    assert_text @image.title
  end

  test "should navigate back to index from folder show" do
    visit home_url(@folder)
    click_on "Voltar"

    assert_selector "h1", text: "Minhas Pastas"
  end

  test "should have link to add new image" do
    visit home_url(@folder)
    assert_link "Nova Imagem"
  end
end
