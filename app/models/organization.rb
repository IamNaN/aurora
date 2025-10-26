# frozen_string_literal: true

class Organization < ApplicationRecord
  has_many :workspaces, dependent: :destroy
  has_many :memberships, through: :workspaces
  has_many :people, through: :memberships
  has_many :conversations, through: :workspaces
  has_many :participations, through: :conversations
  has_many :messages, through: :conversations
  has_many :owners, -> { where(memberships: { role: "owner" }) }, through: :memberships, source: :person
  has_many :messages, dependent: :destroy # denormalize messages to organization for easier access

  validates :name, presence: true, uniqueness: true, length: { maximum: 100 }

  def owner?(person)
    owners.include?(person)
  end

  def add_member(person, role: "member")
    memberships.create(person: person, role: role) unless memberships.exists?(person: person)
  end

  def remove_member(person)
    memberships.find_by(person: person)&.destroy
  end
end
