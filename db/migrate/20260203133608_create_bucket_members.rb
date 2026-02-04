class CreateBucketMembers < ActiveRecord::Migration[8.0]
  def change
    create_table :bucket_members do |t|
      t.references :member, null: false, foreign_key: true
      t.references :bucket, null: false, foreign_key: true

      t.timestamps
    end
  end
end
