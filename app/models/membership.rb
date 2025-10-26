# frozen_string_literal: true

class Membership < ApplicationRecord
  belongs_to :workspace
  belongs_to :person
  has_many :participations, dependent: :destroy
  belongs_to :invited_by, class_name: "Person", optional: true

  enum :role, { member: 0, owner: 1, admin: 2, guest: 3 }, default: :member

  validates :person, presence: true, uniqueness: { scope: :workspace, message: "is already a member of this workspace" }
  validates :role, presence: true
  validates :active, inclusion: { in: [ true, false ] }
  validates :pending, inclusion: { in: [ true, false ] }
  validates :suspended, inclusion: { in: [ true, false ] }
  validates :hidden, inclusion: { in: [ true, false ] }
  validates :alias, length: { maximum: 255 }
  validates :avatar, length: { maximum: 255 }, allow_blank: true
  # validates :settings, presence: true
  validates :invited_at, presence: true, if: -> { pending? }
  validates :invited_by_id, presence: true, if: -> { pending? }
  # validates :joined_at, presence: true, if: -> { active? || !pending? }
  validates :invited_by, presence: true, if: -> { pending? }

  before_validation :set_default_settings

  def self.active_memberships
    where(active: true, suspended: false)
  end

  def self.pending_memberships
    where(pending: true)
  end

  def self.suspended_memberships
    where(suspended: true)
  end

  def self.hidden_memberships
    where(hidden: true)
  end

  private

  def set_default_settings
    self.settings ||= {}
  end
end
