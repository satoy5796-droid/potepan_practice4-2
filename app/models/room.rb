class Room < ApplicationRecord
  belongs_to :user
  has_many :reservations
  has_one_attached :room_image # 施設画像用

  validates :name, :introduction, :price, :address, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 1 }
end
