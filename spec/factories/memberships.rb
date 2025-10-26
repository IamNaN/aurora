FactoryBot.define do
  factory :membership do
    self.alias { "MyString" }
    avatar { "MyString" }
    person
    workspace
    role { 1 }
  end
end
