class User < ApplicationRecord
  # Include default devise modules
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Associations
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  
  # Active Storage
  has_one_attached :avatar
  
  # Validations
  validates :username, presence: true, uniqueness: true
  validates :name, presence: true
  validates :bio, length: { maximum: 150 }, allow_blank: true
end