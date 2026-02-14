class Conversation < ApplicationRecord
  belongs_to :user1, class_name: "User"
  belongs_to :user2, class_name: "User"

  has_many :messages, dependent: :destroy

  scope :between, ->(a, b) do
    where(user1: a, user2: b).or(where(user1: b, user2: a))
  end

  def other_user(me)
    me.id == user1_id ? user2 : user1
  end
end
