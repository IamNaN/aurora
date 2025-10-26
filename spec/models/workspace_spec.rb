require 'rails_helper'

describe Workspace do
  let(:workspace) { create(:workspace) }

  describe "validations" do
    it "is valid with valid attributes" do
      expect(workspace).to be_valid
    end

    it "is not valid without a name" do
      workspace.name = nil
      expect(workspace).not_to be_valid
    end

    it "is not valid without a unique name within the organization" do
      create(:workspace, name: "Unique Workspace", organization: workspace.organization)
      workspace.name = "Unique Workspace"
      expect(workspace).not_to be_valid
    end

    it "is not valid with a name longer than 100 characters" do
      workspace.name = "a" * 101
      expect(workspace).not_to be_valid
    end
  end

  describe "associations" do
    it { should belong_to(:organization) }
    it { should have_many(:conversations) }
    it { should have_many(:memberships) }
    it { should have_many(:people) }
    it { should have_many(:owners) }
  end

  describe "methods" do
    it "returns the owners of the workspace" do
      owner = create(:person)
      workspace.add_member(owner, role: "owner")
      expect(workspace.owners).to include(owner)
      expect(workspace.owner?(owner)).to be_truthy
    end

    it "adds a member to the workspace" do
      user = create(:person)
      expect {
        workspace.add_member(user, role: "member")
      }.to change { workspace.memberships.count }.by(1)
      expect(workspace.memberships.last.person).to eq(user)
    end

    it "removes a member from the workspace" do
      user = create(:person)
      workspace.add_member(user, role: "member")
      expect {
        workspace.remove_member(user)
      }.to change { workspace.memberships.count }.by(-1)
      expect(workspace.memberships.exists?(person: user)).to be_falsey
    end

    it "returns the members of the workspace" do
      user1 = create(:person)
      user2 = create(:person)
      workspace.add_member(user1, role: "member")
      workspace.add_member(user2, role: "member")
      expect(workspace.members).to include(user1, user2)
    end
  end
end
