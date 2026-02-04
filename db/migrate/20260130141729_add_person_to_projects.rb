class AddPersonToProjects < ActiveRecord::Migration[8.0]
  def change
    add_reference :projects, :person, null: true, foreign_key: true
  end
end
