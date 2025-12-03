# Course fields step definitions

Then('I should see a {string} dropdown field') do |field_name|
  expect(page).to have_select(field_name)
end

Then('I should see a {string} field') do |field_name|
  expect(page).to have_field(field_name)
end

Then('I should see an {string} field') do |field_name|
  expect(page).to have_field(field_name)
end

When('I select {string} from {string}') do |option, field|
  select(option, from: field)
end

Given('a course exists with department {string}, course code {string}, and name {string}') do |department, course_code, name|
  creator = FactoryBot.create(:user, role: "professor")
  @course = FactoryBot.create(:course, 
    department: department, 
    course_code: course_code, 
    name: name, 
    creator: creator
  )
end

Then('the {string} field should contain {string}') do |field, value|
  if field == 'Department'
    expected_text = "#{value} - #{Course::DEPARTMENTS[value]}"
    expect(page).to have_select(field, selected: expected_text)
  else
    expect(page).to have_field(field, with: value)
  end
end