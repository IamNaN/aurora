require 'rails_helper'

describe Organization do
  let(:organization) { create(:organization) }

  describe "validations" do
    it "is valid with valid attributes" do
      expect(organization).to be_valid
    end

    it "is not valid without a name" do
      organization.name = nil
      expect(organization).not_to be_valid
    end

    it "is not valid without a unique name" do
      create(:organization, name: "Unique Org")
      organization.name = "Unique Org"
      expect(organization).not_to be_valid
    end

    it "is not valid with a name longer than 100 characters" do
      organization.name = "a" * 101
      expect(organization).not_to be_valid
    end
  end

  describe "associations" do
    it { should have_many(:workspaces) }
    it { should have_many(:people) }
    it { should have_many(:owners) }
  end
end
