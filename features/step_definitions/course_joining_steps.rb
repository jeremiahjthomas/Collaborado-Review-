# Course joining step definitions

Given('I have joined the course {string}') do |course_name|
  course = Course.find_by!(name: course_name)
  user = User.last # Get the current signed-in user
  CourseEnrollment.create!(user: user, course: course)
end

Given('there is a course {string} that I have not joined') do |course_name|
  # Course already exists from background, just ensure not enrolled
  course = Course.find_by!(name: course_name)
  user = User.last # Get the current signed-in user
  enrollment = CourseEnrollment.find_by(user: user, course: course)
  enrollment&.destroy
end

Given('I leave the course {string}') do |course_name|
  course = Course.find_by!(name: course_name)
  user = User.last # Get the current signed-in user
  enrollment = CourseEnrollment.find_by(user: user, course: course)
  enrollment&.destroy
end

Given('the course {string} has a post titled {string}') do |course_name, post_title|
  course = Course.find_by!(name: course_name)
  channel = course.channels.first
  FactoryBot.create(:post, title: post_title, channel: channel, user: FactoryBot.create(:user))
end

When('I join the course {string}') do |course_name|
  course = Course.find_by!(name: course_name)
  visit course_path(course)
  click_button 'Join Course'
end

Then('I should see {string} within the courses section') do |text|
  within '.courses-section' do
    expect(page).to have_content(text)
  end
end

Then('I should not see {string} within the courses section') do |text|
  within '.courses-section' do
    expect(page).not_to have_content(text)
  end
end

Then('I should not see upvote buttons') do
  expect(page).not_to have_button('Upvote')
  expect(page).not_to have_css('[data-action="upvote"]')
end

Then('I should see upvote buttons') do
  expect(page).to have_button('Upvote')
end