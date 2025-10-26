FactoryBot.define do
  factory :credential do
    person
    context { "password" }
    identifier { "user@example.com" }
    challenge { "password!23" }
  end
end
