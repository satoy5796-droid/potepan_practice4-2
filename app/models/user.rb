class User < ApplicationRecord
  has_secure_password
  has_many :rooms
  has_many :reservations
  has_one_attached :icon_image # アイコン画像用

  validates :name, :email, presence: true
  validates :email, uniqueness: true
  # 新規登録時のみパスワードを必須にする（編集時は任意にするため）
  validates :password, presence: true, length: { minimum: 6 }, on: :create
  validates :password, length: { minimum: 6 }, allow_nil: true, on: :update
end
