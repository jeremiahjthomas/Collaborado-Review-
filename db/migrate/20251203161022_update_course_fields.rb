class UpdateCourseFields < ActiveRecord::Migration[8.0]
  def change
    # Add new fields
    add_column :courses, :department, :string
    add_column :courses, :course_code, :string
    add_column :courses, :instructor, :string
    
    # Add indexes for performance
    add_index :courses, :department
    add_index :courses, [:department, :course_code]
    
    # Keep CRN for now to support existing data during transition
    # We can remove it later once all references are updated
  end
end
