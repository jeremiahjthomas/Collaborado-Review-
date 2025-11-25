FactoryBot.define do
  factory :post_upvote do
    association :post
    association :user
  end
end
