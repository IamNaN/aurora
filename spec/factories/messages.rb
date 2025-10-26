FactoryBot.define do
  factory :message do
    organization { nil }
    conversation { nil }
    person { nil }
    content { "MyText" }
  end
end
