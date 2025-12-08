# Channel search step definitions

Given('the course has channels named {string}, {string}, and {string}') do |channel1, channel2, channel3|
  @course ||= Course.last
  FactoryBot.create(:channel, name: channel1, course: @course)
  FactoryBot.create(:channel, name: channel2, course: @course)
  FactoryBot.create(:channel, name: channel3, course: @course)
end

Given('the course has a channel named {string}') do |name|
  @course ||= Course.last
  FactoryBot.create(:channel, name: name, course: @course)
end

Given('the course has a channel named {string} with description {string}') do |name, description|
  @course ||= Course.last
  FactoryBot.create(:channel, name: name, description: description, course: @course)
end

Then('I should see a search box for channels') do
  expect(page).to have_field('search')
end

When('I search for {string} in the channels search') do |search_term|
  fill_in 'search', with: search_term
  click_button 'Search Channels'
end

Then('I should see the channel {string}') do |channel_name|
  expect(page).to have_content channel_name
end

Then('I should not see the channel {string}') do |channel_name|
  expect(page).not_to have_content channel_name
end

Given('the channel {string} has a post with content {string}') do |channel_name, post_content|
  @course ||= Course.last
  channel = @course.channels.find_by(name: channel_name)
  user = User.first # Assuming there's a user available for creating posts
  FactoryBot.create(:post, content: post_content, channel: channel, user: user)
end

Given('the channel {string} has a post with title {string}') do |channel_name, post_title|
  @course ||= Course.last
  channel = @course.channels.find_by(name: channel_name)
  user = User.first # Assuming there's a user available for creating posts
  FactoryBot.create(:post, title: post_title, content: 'Default content', channel: channel, user: user)
end

Given('the channel {string} has a post with a comment containing {string}') do |channel_name, comment_content|
  @course ||= Course.last
  channel = @course.channels.find_by(name: channel_name)
  user = User.first # Assuming there's a user available for creating posts and comments
  post = FactoryBot.create(:post, channel: channel, user: user)
  FactoryBot.create(:comment, content: comment_content, post: post, user: user)
end
