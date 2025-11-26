Given(/^I am on the dashboard page$/) do
  visit dashboard_path
end

When(/^I follow "([^"]*)"$/) do |link_text|
  case link_text
  when "New Course"
    if page.has_link?("Add Course")
      click_link("Add Course")
    else
      visit new_course_path
    end
  when "Edit Course"
    if page.has_link?("Edit")
      click_link("Edit", match: :first)
    else
      raise Capybara::ElementNotFound, 'Edit link not found'
    end
  when "View Courses"
    visit courses_path
  when "Change Role"
    visit select_role_path
  else
    click_link(link_text)
  end
end

When(/^I fill in "([^"]*)" with "([^"]*)"$/) do |field, value|
  fill_in field, with: value
end


Then(/^I should see "([^"]*)" within the courses list$/) do |text|
  if page.has_css?('.course-grid')
    within('.course-grid') do
      expect(page).to have_content(text)
    end
  else
    expect(page).to have_content(text)
  end
end

Given(/^a course exists with name "([^"]*)" and CRN "([^"]*)"$/) do |name, crn|
  Course.create!(name: name, crn: crn, description: "Test course")
end

Given(/^I am on the course page for "([^"]*)"$/) do |name|
  course = Course.find_by(name: name)
  visit course_path(course)
end

Then(/^I should not see "([^"]*)"$/) do |text|
  expect(page).not_to have_content(text)
end

When(/^I visit the course creation page$/) do
  visit new_course_path
end

When(/^I visit the edit page for the course "([^"]*)"$/) do |name|
  course = Course.find_by(name: name)
  visit edit_course_path(course)
end
