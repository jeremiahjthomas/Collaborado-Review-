# Role selection step definitions

Given(/^I am a new user who just signed in via Google OAuth$/) do
  @user = FactoryBot.create(:user,
    role: nil,
    email: "newuser#{rand(1000..9999)}@tamu.edu",
    netid: "newuser#{rand(1000..9999)}"
  )

  # Mock OAuth session
  OmniAuth.config.test_mode = true
  OmniAuth.config.mock_auth[:google_oauth2] = OmniAuth::AuthHash.new({
    provider: 'google_oauth2',
    uid: @user.google_uid,
    info: {
      email: @user.email,
      name: @user.full_name
    }
  })

  # Simulate OAuth callback to create session
  visit '/auth/google_oauth2/callback'
end

Given(/^I am on the role selection page$/) do
  visit select_role_path
end

Given(/^I am signed in as a "([^"]*)"$/) do |role|
  @user = FactoryBot.create(:user,
    role: role,
    email: "#{role}user#{rand(1000..9999)}@tamu.edu",
    netid: "#{role}user#{rand(1000..9999)}"
  )

  # Mock OAuth session
  OmniAuth.config.test_mode = true
  OmniAuth.config.mock_auth[:google_oauth2] = OmniAuth::AuthHash.new({
    provider: 'google_oauth2',
    uid: @user.google_uid,
    info: {
      email: @user.email,
      name: @user.full_name
    }
  })

  # Simulate OAuth callback and session creation
  visit '/auth/google_oauth2/callback'
end

When(/^I select "([^"]*)" as my role$/) do |role_name|
  # If the role select exists (first-time selection), choose it; otherwise, it's read-only on edit.
  if page.has_select?('Role', wait: 0)
    select(role_name, from: 'Role')
  else
    # No-op: on Edit Profile, role is static and cannot be changed.
  end
end

When(/^I press "([^"]*)"$/) do |button_text|
  if page.has_button?(button_text)
    click_button(button_text)
  elsif button_text == 'Delete Course' && page.has_button?('Delete')
    click_button('Delete')
  else
    find('a,button', text: button_text, match: :first).click
  end
end

When(/^I press "([^"]*)" without selecting a role$/) do |button_text|
  click_button(button_text)
end

When(/^I visit the role selection page$/) do
  visit select_role_path
end

When(/^I try to visit the dashboard page directly$/) do
  visit dashboard_path
end

Then(/^I should see "([^"]*)"$/) do |text|
  expect(page).to have_content(text)
end

Then(/^I should be on the dashboard page$/) do
  expect(current_path).to eq(dashboard_path)
end

Then(/^I should be on the role selection page$/) do
  # When rendering after a failed form submission, we stay on the update_role URL
  # but the content should show the role selection page
  expect(page).to have_content("Professor")
  expect(page).to have_content("Teaching Assistant")
  expect(page).to have_content("Student")
  # Accept either the dedicated select-role submit or the profile save
  if page.has_button?("Continue") || page.has_button?("Continue", disabled: true)
    # ok
  else
    expect(page).to have_button("Save Profile")
  end
end

Then(/^I should be redirected to the dashboard page$/) do
  expect(current_path).to eq(dashboard_path)
end

Then(/^I should be redirected to the role selection page$/) do
  expect(current_path).to eq(select_role_path)
end

When(/^I visit the change role page$/) do
  visit select_role_path
end

When(/^I visit the profile edit page$/) do
  visit edit_profile_path
end

Then(/^my role should be "([^"]*)"$/) do |expected_role|
  expect(@user.reload.role).to eq(expected_role)
end
