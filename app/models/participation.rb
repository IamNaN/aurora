class Participation < ApplicationRecord
  belongs_to :conversation
  belongs_to :membership
  has_one :person, through: :membership
  has_many :messages, dependent: :destroy
  belongs_to :invited_by, class_name: "Membership", optional: true
end
