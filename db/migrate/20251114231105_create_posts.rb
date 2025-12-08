class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.string :title
      t.text :content
      # 'type' is a reserved STI column in Rails; we still create it but disable STI in the model
      t.string :type
      t.references :channel, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :upvote_count, default: 0, null: false

      t.timestamps
    end
  end
end
