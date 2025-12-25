class HomeController < ApplicationController
  def index
    @folders = Folder.active.order(:name)
  end

  def show
    @folder = Folder.find(params[:id])
    @images = @folder.images.active.order(:title)
  end
end
