FactoryBot.define do
  factory :comment do
    content { "MyText" }
    post { nil }
    user { nil }
    upvote_count { 1 }
  end
end
