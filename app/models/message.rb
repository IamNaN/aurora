class Message < ApplicationRecord
  belongs_to :conversation, counter_cache: true
  belongs_to :participation
  has_one :membership, through: :participation
  has_one :person, through: :membership
  after_create :broadcast_to_conversation

  def broadcast_to_conversation
    broadcast_append_to([ conversation, "messages" ],
                          target: "messages-list",
                          partial: "messages/message",
                          locals: { message: self }
                        )

  end
end
