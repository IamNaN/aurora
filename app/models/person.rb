class Person < ApplicationRecord
  has_many :credentials, dependent: :destroy
  has_many :memberships, dependent: :destroy
  has_many :workspaces, through: :memberships
  has_many :organizations, through: :workspaces
  has_many :participations, through: :memberships
  has_many :conversations, through: :participations
end
