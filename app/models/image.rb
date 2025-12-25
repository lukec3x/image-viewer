class Image < ApplicationRecord
  belongs_to :folder

  validates :title, presence: true

  scope :active, -> { where(active: true) }
end
