FactoryBot.define do
  factory :course_enrollment do
    user { nil }
    course { nil }
    role { "MyString" }
  end
end
