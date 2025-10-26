require "json"
require "faker"
require "debug"

# Clear existing records
[ Message, Participation, Conversation, Membership, Workspace, Organization, Credential, Person ].each(&:delete_all)

ActiveRecord::Base.connection.tables.each do |t|
  ActiveRecord::Base.connection.reset_pk_sequence!(t)
end

demo = Person.create!
Credential.create!(
  person: demo,
  context: "email",
  identifier: "demo@example.com",
  challenge: "password123"
)

organizations = 5.times.map do
  Organization.create!(
    name: Faker::Company.unique.name,
    description: Faker::Lorem.paragraph
    # logo: ActiveStorage::Blob.create_and_upload!(io: File.open(Rails.root.join("app/assets/images/placeholder.png")), filename: "logo.png")
  )
end

workspaces = organizations.flat_map do |organization|
  3.times.map do
    workspace = Workspace.create!(
      organization: organization,
      name: Faker::Commerce.department,
      description: Faker::Lorem.paragraph
    )

    Membership.create!(
      alias: "Demo",
      workspace: workspace,
      person: demo
    )

    10.times do
      person = Person.create!
      membership = Membership.create!(
        alias: Faker::Name.unique.name,
        workspace: workspace,
        person: person,
        role: Membership.roles.keys.sample
      )
    end

    (rand(10)+1).times do
      conversation = Conversation.create!(
        workspace: workspace,
        name: Faker::Company.catch_phrase,
        description: Faker::Lorem.paragraph,
        created_by: workspace.memberships.sample,
        visibility: Conversation.visibilities.keys.sample
      )

      5.times do
        Participation.create!(
          conversation: conversation,
          membership: workspace.memberships.sample # ,
          # role: Participation.roles.keys.sample
        )
      end

      (rand(30)).times do
        Message.create!(
          conversation: conversation,
          participation: conversation.participations.sample,
          content: Faker::Lorem.sentences(number: rand(10)+1).join(" ")
        )
      end
    end
  end
end
