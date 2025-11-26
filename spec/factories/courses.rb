FactoryBot.define do
  factory :course do
    sequence(:name) { |n| "CSCE #{100 + n}" }
    sequence(:crn) { |n| "#{10000 + n}" }
    description { "Course description" }
    association :creator, factory: :user
  end
end
