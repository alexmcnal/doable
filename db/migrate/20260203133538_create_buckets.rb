class CreateBuckets < ActiveRecord::Migration[8.0]
  def change
    create_table :buckets do |t|
      t.string :name

      t.timestamps
    end
  end
end
