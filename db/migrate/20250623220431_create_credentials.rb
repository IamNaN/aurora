class CreateCredentials < ActiveRecord::Migration[8.0]
  def change
    create_table :credentials do |t|
      t.references :person, null: false, foreign_key: true
      t.string :context
      t.string :identifier
      t.string :challenge_digest
      t.jsonb :supplemental

      t.timestamps
    end
  end
end
