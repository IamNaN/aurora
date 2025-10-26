class CreateParticipations < ActiveRecord::Migration[8.0]
  def change
    create_table :participations do |t|
      t.references :conversation, null: false, foreign_key: true
      t.references :membership, null: false, foreign_key: true
      t.references :invited_by, null: true, foreign_key: { to_table: :memberships }
      t.datetime :removed_at
      t.references :removed_by, null: true, foreign_key: { to_table: :memberships }
      t.integer :removal_reason
      t.jsonb :settings, default: {}

      t.timestamps
    end
  end
end
