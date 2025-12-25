class HomeController < ApplicationController
  def index
    @folders = Folder.active.order(:name)
  end

  def show
    @folder = Folder.find(params[:id])
    @images = @folder.images.random.order(:title)
  end

  def discover
    @images = Image.includes(:folder)
                   .where(folder: Folder.active)
                   .active
                   .order(Arel.sql("RANDOM()"))
                   .limit(24)
  end
end
