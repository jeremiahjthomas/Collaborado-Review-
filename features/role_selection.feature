Feature: Role selection
  As a new user
  I want to select my role when I first sign in with Google
  So that I can access appropriate features for my role

  Background:
    Given I am a new user who just signed in via Google OAuth

  Scenario: New user selects Moderator role
    Given I am on the role selection page
    When I select "Moderator" as my role
    And I press "Continue"
    Then I should see "Role saved successfully."
    And I should be on the dashboard page
    And my role should be "moderator"

  Scenario: New user selects student role
    Given I am on the role selection page
    When I select "Student" as my role
    And I press "Continue"
    Then I should see "Role saved successfully."
    And I should be on the dashboard page
    And my role should be "student"

  Scenario: User with existing role visiting role selection goes to dashboard
    Given I am signed in as a "admin"
    When I visit the role selection page
    Then I should be on the dashboard page

  Scenario: User tries to continue without selecting role
    Given I am on the role selection page
    When I press "Continue" without selecting a role
    Then I should see "Role is not included"
    And I should be on the role selection page

  Scenario: User without role cannot access other pages
    Given I am a new user who just signed in via Google OAuth
    When I try to visit the dashboard page directly
    Then I should be redirected to the role selection page

  Scenario: User cannot change role from Profile after first selection
    Given I am signed in as a "student"
    When I am on the dashboard page
    And I follow "Profile"
    Then I should see "Edit Profile"
    When I select "Moderator" as my role
    And I press "Save Profile"
    Then I should see "Profile updated successfully"
    And I should be on the dashboard page
    And my role should be "student"

  Scenario: User role remains unchanged when editing Profile
    Given I am signed in as a "moderator"
    When I visit the profile edit page
    Then I should see "Edit Profile"
    When I select "Student" as my role
    And I press "Save Profile"
    Then I should see "Profile updated successfully"
    And my role should be "moderator"

  Scenario: Moderator cannot change to student via Profile
    Given I am signed in as a "moderator"
    When I am on the dashboard page
    And I follow "Profile"
    Then I should see "Edit Profile"
    When I select "Student" as my role
    And I press "Save Profile"
    Then I should see "Profile updated successfully"
    And my role should be "moderator"

  Scenario: Student cannot change to Moderator via Profile
    Given I am signed in as a "student"
    When I am on the dashboard page
    And I follow "Profile"
    Then I should see "Edit Profile"
    When I select "Moderator" as my role
    And I press "Save Profile"
    Then I should see "Profile updated successfully"
    And my role should be "student"
    When I am on the dashboard page
    Then I should not see "Add Course"