require 'rails_helper'

describe Membership do
  let(:membership) { create(:membership) }

  describe "validations" do
    it "is valid with valid attributes" do
      expect(membership).to be_valid
    end

    it "is not valid without a user" do
      membership.person = nil
      expect(membership).not_to be_valid
    end

    it "is not valid without a workspace" do
      membership.workspace = nil
      expect(membership).not_to be_valid
    end

    it "is not valid with a duplicate user in the same workspace" do
      _membership = build(:membership, person: membership.person, workspace: membership.workspace)
      expect(_membership).not_to be_valid
    end

    it "is not valid with a role that is not in the defined roles" do
      expect { membership.role = 'invalid_role' }.to raise_error(ArgumentError)
      # expect(membership).not_to be_valid
    end

    it "is valid when pending with an invited_at timestamp and invited_by" do
      membership.pending = true
      expect(membership).to be_invalid
      membership.invited_at = Time.current
      membership.invited_by = create(:person)
      expect(membership).to be_valid
    end
  end

  describe "associations" do
    it { should belong_to(:person) }
    it { should belong_to(:workspace) }
  end

  describe "roles" do
    it "has a list of valid roles" do
      expect(Membership.roles.keys).to include('admin', 'member', 'guest')
    end
  end

  describe "scopes" do
    it "returns active memberships" do
      active_membership = create(:membership, active: true, suspended: false)
      expect(Membership.active_memberships).to include(active_membership)
    end

    it "returns suspended memberships" do
      suspended_membership = create(:membership, suspended: true)
      expect(Membership.suspended_memberships).to include(suspended_membership)
    end

    it "returns pending memberships" do
      pending_membership = create(:membership, pending: true, invited_at: Time.current, invited_by: create(:person))
      expect(Membership.pending_memberships).to include(pending_membership)
    end

    it "returns hidden memberships" do
      hidden_membership = create(:membership, hidden: true)
      expect(Membership.hidden_memberships).to include(hidden_membership)
    end
  end
end
