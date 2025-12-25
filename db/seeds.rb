# frozen_string_literal: true

IMAGE_EXTENSIONS = %w[.jpg .jpeg .png .gif .webp].freeze

image_path = ENV.fetch("IMAGE_PATH", nil)

if image_path.nil?
  puts "⚠️  IMAGE_PATH not defined. Set the IMAGE_PATH environment variable."
  puts "   Example: IMAGE_PATH=/path/to/images rails db:seed"
  exit
end

unless Dir.exist?(image_path)
  puts "❌ Directory '#{image_path}' does not exist."
  exit
end

puts "📁 Processing images in: #{image_path}"

Dir.children(image_path).sort.each do |folder_name|
  folder_path = File.join(image_path, folder_name)

  next unless File.directory?(folder_path)

  folder = Folder.find_or_create_by!(name: folder_name)
  puts "\n📂 Folder: #{folder_name}"

  images_found = Dir.children(folder_path).select do |file|
    file_path = File.join(folder_path, file)
    File.file?(file_path) && IMAGE_EXTENSIONS.include?(File.extname(file).downcase)
  end

  images_found.sort.each do |image_file|
    image = folder.images.find_or_create_by!(title: image_file)
  end

  puts "   ✅ #{images_found.count} image(s) processed"
end

puts "\n🎉 Seed completed!"
puts "   Total folders: #{Folder.count}"
puts "   Total images: #{Image.count}"
