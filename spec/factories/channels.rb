FactoryBot.define do
  factory :channel do
    sequence(:name) { |n| "Channel #{n}" }
    description { "Channel description" }
    association :course
  end
end
