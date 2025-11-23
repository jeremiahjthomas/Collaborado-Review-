Feature: Course management
  As a professor
  I want to create, edit, and delete courses
  So that I can manage the courses I teach

  @course_crud
  Scenario: Professor creates a new course
    Given I am signed in as a "prof"
    And I am on the dashboard page
    When I follow "New Course"
    And I fill in "Name" with "Intro to Testing"
    And I fill in "CRN" with "CSCE606"
    And I fill in "Description" with "A short course about testing practices."
    And I press "Create Course"
    Then I should see "Course was successfully created"
    And I should see "Intro to Testing" within the courses list

  Scenario: Professor edits an existing course
    Given I am signed in as a "prof"
    And a course exists with name "Intro to Testing" and CRN "CSCE606"
    And I am on the course page for "Intro to Testing"
    When I follow "Edit Course"
    And I fill in "Name" with "Advanced Testing"
    And I press "Update Course"
    Then I should see "Course was successfully updated"
    And I should see "Advanced Testing"

  Scenario: Professor deletes a course
    Given I am signed in as a "prof"
    And a course exists with name "Intro to Testing" and CRN "CSCE606"
    And I am on the course page for "Intro to Testing"
    When I press "Delete Course"
    Then I should see "Course was successfully deleted"
    And I should not see "Intro to Testing"
