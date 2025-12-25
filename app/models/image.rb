class Image < ApplicationRecord
  belongs_to :folder

  validates :title, presence: true

  scope :active, -> { where(active: true) }

  def self.random
    active.order(Arel.sql("RANDOM()"))
  end

  def self.random_from_folder(folder)
    folder.images.active.order(Arel.sql("RANDOM()"))
  end
end
