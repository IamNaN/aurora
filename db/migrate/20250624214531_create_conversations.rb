class CreateConversations < ActiveRecord::Migration[8.0]
  def change
    create_table :conversations do |t|
      t.references :workspace, null: false, foreign_key: true
      t.references :created_by, null: false, foreign_key: true, foreign_key: { to_table: :memberships }
      t.integer :visibility
      t.jsonb :settings, default: {}
      t.datetime :last_message_at
      t.datetime :archived_at
      t.datetime :deleted_at
      t.string :name
      t.text :description
      t.integer :messages_count, default: 0

      t.timestamps
    end
  end
end
