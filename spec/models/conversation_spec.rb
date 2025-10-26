require 'rails_helper'

describe Conversation do
  let(:conversation) { create(:conversation) }

  describe "validations" do
    it "is valid with valid attributes" do
      expect(conversation).to be_valid
    end

    it "is not valid without a title" do
      conversation.name = nil
      expect(conversation).not_to be_valid
    end

    it "is not valid without a unique title within the workspace" do
      create(:conversation, name: "Unique Conversation", workspace: conversation.workspace)
      conversation.name = "Unique Conversation"
      expect(conversation).not_to be_valid
    end

    it "is not valid with a title longer than 255 characters" do
      conversation.name = "a" * 256
      expect(conversation).not_to be_valid
    end
  end

  describe "associations" do
    it { should belong_to(:workspace) }
    # it { should have_many(:messages) }
  end

  describe "methods" do
    xit "returns the messages in the conversation" do
      message = create(:message, conversation: conversation)
      expect(conversation.messages).to include(message)
    end

    xit "adds a message to the conversation" do
      message = build(:message, conversation: conversation)
      expect {
        conversation.messages << message
      }.to change { conversation.messages.count }.by(1)
      expect(conversation.messages.last).to eq(message)
    end
  end
end
