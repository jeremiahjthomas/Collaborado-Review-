class CreateCourses < ActiveRecord::Migration[8.0]
  def change
    create_table :courses do |t|
      t.string :name
      t.string :crn
      t.text :description
      t.bigint :created_by

      t.timestamps
    end

    add_index :courses, :crn, unique: true
    add_foreign_key :courses, :users, column: :created_by
  end
end
