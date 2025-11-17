FactoryBot.define do
  factory :post do
    title { "MyString" }
    content { "MyText" }
    post_type { "MyString" }
    channel { nil }
    user { nil }
    upvote_count { 1 }
  end
end
