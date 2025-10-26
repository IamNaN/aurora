# frozen_string_literal: true

class Workspace < ApplicationRecord
  belongs_to :organization
  has_many :conversations, dependent: :destroy
  has_many :memberships, dependent: :destroy
  has_many :people, through: :memberships
  has_many :owners, -> { where(memberships: { role: "owner" }) }, through: :memberships, source: :person

  validates :name, presence: true, uniqueness: { scope: :organization_id }, length: { maximum: 100 }

  def owner?(person)
    owners.include?(person)
  end

  def add_member(person, role: "member")
    memberships.create(person: person, role: role) unless memberships.exists?(person: person)
  end

  def remove_member(person)
    memberships.find_by(person: person)&.destroy
  end

  def members
    people
  end
end
