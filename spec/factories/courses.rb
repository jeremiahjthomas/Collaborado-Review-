FactoryBot.define do
  factory :course do
    name { "Sample Course" }
    crn { "CSCE#{rand(100..999)}" }
    description { "A sample course for testing" }
    
    association :creator, factory: :user
  end
end