FactoryBot.define do
  factory :comment do
    sequence(:content) { |n| "This is comment number #{n}" }
    association :post
    association :user
    upvote_count { 0 }
  end
end
