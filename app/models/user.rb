class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :posts, dependent: :destroy

  has_many :contacts, dependent: :destroy
  has_many :contact_users, through: :contacts, source: :contact_user

  has_many :messages, dependent: :destroy

  has_many :notifications, dependent: :destroy




end


