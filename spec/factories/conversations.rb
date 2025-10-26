FactoryBot.define do
  factory :conversation do
    workspace
    sequence(:name) { |a| "My Conversation #{a}" }
    visibility { "_public" }

    after(:create) do |conversation|
      create_list(:participation, 1, conversation: conversation)
    end
  end
end
