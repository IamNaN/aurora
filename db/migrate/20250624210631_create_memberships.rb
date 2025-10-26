class CreateMemberships < ActiveRecord::Migration[8.0]
  def change
    create_table :memberships do |t|
      t.references :workspace, null: false, foreign_key: true
      t.references :person, null: false, foreign_key: true
      t.references :invited_by, null: true, foreign_key: { to_table: :people }
      t.string :alias
      t.string :avatar
      t.jsonb :settings, default: {}
      t.integer :role, default: 0
      t.boolean :active, default: true
      t.boolean :pending, default: false
      t.boolean :suspended, default: false
      t.datetime :invited_at
      t.datetime :joined_at
      t.datetime :viewed_at
      t.boolean :hidden, default: false

      t.timestamps
    end
  end
end
