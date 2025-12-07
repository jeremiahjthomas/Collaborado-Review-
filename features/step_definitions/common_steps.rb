# Common step definitions

# Authentication steps
Given(/^I am signed in as a "([^"]*)"$/) do |role|
  @current_user = FactoryBot.create(:user, role: role, email: "test_#{role}@tamu.edu", netid: "test_#{role}")
  
  # Set up OmniAuth mock
  OmniAuth.config.mock_auth[:google_oauth2] = OmniAuth::AuthHash.new({
    provider: 'google_oauth2',
    uid: @current_user.google_uid,
    info: {
      name: @current_user.full_name,
      email: @current_user.email
    }
  })
  
  # Simulate the OAuth callback
  visit '/auth/google_oauth2/callback'
end

Given(/^I am a new user who just signed in via Google OAuth$/) do
  # Create a user without a role (will get default 'student' role)
  @auth_hash = OmniAuth::AuthHash.new({
    provider: 'google_oauth2',
    uid: '123456789',
    info: {
      name: 'New User',
      email: 'newuser@tamu.edu'
    }
  })
  
  OmniAuth.config.mock_auth[:google_oauth2] = @auth_hash
  visit '/auth/google_oauth2/callback'
end

# Common assertion steps
Then(/^I should see "([^"]*)"$/) do |text|
  expect(page).to have_content(text)
end

Then(/^I should not see "([^"]*)"$/) do |text|
  expect(page).not_to have_content(text)
end

When(/^I press "([^"]*)"$/) do |button|
  click_button(button)
end

# Page navigation steps
Given(/^I am on the dashboard page$/) do
  visit dashboard_path
end

Then(/^I should be on the dashboard page$/) do
  expect(current_path).to eq(dashboard_path)
end

When(/^I try to visit the dashboard page directly$/) do
  visit dashboard_path
end

# Profile steps
When(/^I visit the profile edit page$/) do
  visit edit_profile_path
end

When(/^I am on the profile edit page$/) do
  visit edit_profile_path
end

# Role-related steps
Then(/^my role should be "([^"]*)"$/) do |role|
  @current_user.reload
  expect(@current_user.role).to eq(role)
end

When(/^I select "([^"]*)" as my role$/) do |role|
  # This step is now a no-op since role selection is removed
  # but we keep it for backward compatibility with old tests
end

When(/^I press "([^"]*)" without selecting a role$/) do |button|
  click_button(button)
end
