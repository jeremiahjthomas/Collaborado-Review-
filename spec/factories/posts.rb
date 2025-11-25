FactoryBot.define do
  factory :post do
    sequence(:title) { |n| "Post Title #{n}" }
    content { "This is the content of the post" }
    type { "question" }
    resolved { false }
    upvote_count { 0 }
    association :channel
    association :user

    trait :question do
      type { "question" }
      resolved { false }
    end

    trait :note do
      type { "note" }
    end

    trait :resolved do
      type { "question" }
      resolved { true }
    end
  end
end
