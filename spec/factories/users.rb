FactoryBot.define do
  factory :user do
    sequence(:netid) { |n| "user#{n}" }
    sequence(:email) { |n| "user#{n}@tamu.edu" }
    first_name { "John" }
    last_name { "Doe" }
    role { "student" }
    provider { "google_oauth2" }
    sequence(:google_uid) { |n| "google_uid_#{n}" }
    last_login_at { 1.day.ago }
  end
end
