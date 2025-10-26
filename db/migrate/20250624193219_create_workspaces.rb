class CreateWorkspaces < ActiveRecord::Migration[8.0]
  def change
    create_table :workspaces do |t|
      t.references :organization, null: false, foreign_key: true
      t.string :name
      t.text :description
      t.jsonb :settings, default: {}
      t.integer :visibility, default: 0

      t.timestamps
    end
  end
end
