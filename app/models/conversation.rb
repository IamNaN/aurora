# frozen_string_literal: true

class Conversation < ApplicationRecord
  belongs_to :workspace
  belongs_to :created_by, class_name: 'Membership', foreign_key: 'created_by_id'
  has_many :participations, dependent: :destroy
  has_many :memberships, through: :participations
  has_many :people, through: :memberships
  has_many :messages, dependent: :destroy

  enum :visibility, { _public: 0, _private: 1 }, default: :_private

  validates :name, presence: true, length: { maximum: 255 }, uniqueness: { scope: :workspace_id }
  validates :visibility, presence: true
  validates :participations, length: { minimum: 1 },
            unless: :new_record?

  def owner?(person)
    owners.include?(person)
  end

  def add_member(member)
    participants.create(membership: member) unless participants.exists?(membership: member)
  end

  def remove_member(member)
    memberships.find_by(membership: member)&.destroy
  end
end
