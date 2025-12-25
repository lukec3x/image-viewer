module ApplicationHelper
  def image_url_for(image)
    base_url = ENV.fetch("NGINX_IMAGE_URL")
    "#{base_url}/#{image.folder.name}/#{image.title}"
  end
end
