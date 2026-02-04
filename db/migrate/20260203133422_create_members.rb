class CreateMembers < ActiveRecord::Migration[8.0]
  def change
    create_table :members do |t|
      t.references :person, null: false, foreign_key: true

      t.timestamps
    end
  end
end
