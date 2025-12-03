# All Courses step definitions

Given('the following courses exist:') do |table|
  table.hashes.each do |course_data|
    creator = FactoryBot.create(:user, role: 'professor')
    FactoryBot.create(:course,
      name: course_data['name'],
      department: course_data['department'], 
      course_code: course_data['course_code'],
      instructor: course_data['instructor'],
      creator: creator
    )
  end
end

Given('I am on the all courses page') do
  visit courses_path
end

Then('I should see a {string} filter dropdown') do |field_name|
  expect(page).to have_select(field_name.downcase)
end

When('I select {string} from the department filter') do |option|
  select(option, from: 'department')
end

Then('I should see a search box for courses') do
  expect(page).to have_field('search')
end

When('I search for {string} in the courses search') do |search_term|
  fill_in 'search', with: search_term
  click_button 'Filter Courses'
end

Given('I have filtered courses by department {string}') do |department|
  visit courses_path
  select("#{department} - #{Course::DEPARTMENTS[department]}", from: 'department')
  click_button 'Filter Courses'
end