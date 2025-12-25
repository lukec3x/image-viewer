class Folder < ApplicationRecord
  has_many :images, dependent: :destroy

  validates :name, presence: true

  scope :active, -> { where(active: true) }
end
