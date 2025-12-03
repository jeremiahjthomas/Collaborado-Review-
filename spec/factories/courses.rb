FactoryBot.define do
  factory :course do
    sequence(:name) { |n| "Course #{100 + n}" }
    department { 'CSCE' }
    sequence(:course_code) { |n| (100 + n).to_s }
    instructor { 'Dr. Test Instructor' }
    description { "Course description" }
    association :creator, factory: :user
    
    # For backward compatibility during transition
    sequence(:crn) { |n| "#{10000 + n}" }
  end
end
