class PrivateMessage < ApplicationRecord
  belongs_to :sender, class_name: "User"
  has_many :private_message_users
  has_many :recipients, through: :private_message_users, source: :user

  validates :content, presence: true
end
