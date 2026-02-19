class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :gossip

  validates :content, length: { minimum: 2, maximum: 500 }
end
