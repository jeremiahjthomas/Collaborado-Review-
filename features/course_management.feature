Feature: Course management
  As an admin
  I want to create, edit, and delete courses
  So that I can manage the courses in the platform

  @course_crud
  Scenario: Admin creates a new course
    Given I am signed in as a "admin"
    And I am on the dashboard page
    When I follow "New Course"
    And I fill in "Name" with "Intro to Testing"
    And I select "CSCE - Computer Sci & Engr" from "Department"
    And I fill in "Course Code" with "606"
    And I fill in "Instructor" with "Dr. Test Instructor"
    And I fill in "Description" with "A short course about testing practices."
    And I press "Create Course"
    Then I should see "Course was successfully created"
    And I should see "Intro to Testing" within the courses list

  Scenario: Admin edits an existing course
    Given I am signed in as a "admin"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And I am on the course page for "Intro to Testing"
    When I follow "Edit Course"
    And I fill in "Name" with "Advanced Testing"
    And I press "Update Course"
    Then I should see "Course was successfully updated"
    And I should see "Advanced Testing"

  Scenario: Admin deletes a course
    Given I am signed in as a "admin"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And I am on the course page for "Intro to Testing"
    When I press "Delete Course"
    Then I should see "Course was successfully deleted"
    And I should not see "Intro to Testing"

  Scenario: Student cannot access course creation or editing
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    When I visit the course creation page
    Then I should see "Access Denied"
    And I should be on the dashboard page
    When I visit the edit page for the course "Intro to Testing"
    Then I should see "Access Denied"

  Scenario: Student can view course details but not see management options
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    When I am on the course page for "Intro to Testing"
    Then I should see "Intro to Testing"
    And I should see "CSCE 606"
    And I should not see "Edit Course"
    And I should not see "Delete Course"
    When I am on the dashboard page
    Then I should not see "New Course"

  Scenario: Moderator can view course details but not see management options
    Given I am signed in as a "moderator"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    When I am on the course page for "Intro to Testing"
    Then I should see "Intro to Testing"
    And I should see "CSCE 606"
    And I should not see "Edit Course"
    And I should not see "Delete Course"
    When I am on the dashboard page
    Then I should not see "New Course"

  Scenario: All users can access courses list via My Courses button
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    When I am on the dashboard page
    And I follow "View All Courses"
    Then I should see "All Courses"
    And I should see "Intro to Testing"
    And I should not see "New Course"

  Scenario: Admin can see course management options on courses index
    Given I am signed in as a "admin"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    When I am on the dashboard page
    And I follow "View All Courses"
    Then I should see "All Courses"
    And I should see "Intro to Testing"
    And I should see "New Course"

  @channel_search
  Scenario: User can search for channels by name
    Given I am signed in as a "admin"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has channels named "General Discussion", "Homework Help", and "Project Ideas"
    When I am on the course page for "Intro to Testing"
    Then I should see a search box for channels
    When I search for "Homework" in the channels search
    Then I should see the channel "Homework Help"
    And I should not see the channel "General Discussion"
    And I should not see the channel "Project Ideas"

  Scenario: User can search for channels by description
    Given I am signed in as a "admin"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has a channel named "Help Desk" with description "Get help with assignments"
    And the course has a channel named "Announcements" with description "Important course updates"
    When I am on the course page for "Intro to Testing"
    And I search for "assignments" in the channels search
    Then I should see the channel "Help Desk"
    And I should not see the channel "Announcements"

  Scenario: Empty search shows all channels
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has channels named "General Discussion", "Homework Help", and "Project Ideas"
    When I am on the course page for "Intro to Testing"
    And I search for "" in the channels search
    Then I should see the channel "General Discussion"
    And I should see the channel "Homework Help"
    And I should see the channel "Project Ideas"

  Scenario: No channels match search criteria
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has channels named "General Discussion", "Homework Help", and "Project Ideas"
    When I am on the course page for "Intro to Testing"
    And I search for "Nonexistent" in the channels search
    Then I should see "No channels found"
    And I should not see the channel "General Discussion"
    And I should not see the channel "Homework Help"
    And I should not see the channel "Project Ideas"

  Scenario: User can search for channels by post content
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has a channel named "General Discussion"
    And the course has a channel named "Homework Help"
    And the channel "General Discussion" has a post with content "Welcome to the debugging workshop"
    And the channel "Homework Help" has a post with content "Submit your assignments here"
    When I am on the course page for "Intro to Testing"
    And I search for "debugging" in the channels search
    Then I should see the channel "General Discussion"
    And I should not see the channel "Homework Help"

  Scenario: User can search for channels by post titles
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has a channel named "General Discussion"
    And the course has a channel named "Project Ideas"
    And the channel "General Discussion" has a post with title "Debugging Best Practices"
    And the channel "Project Ideas" has a post with title "Mobile App Development Guide"
    When I am on the course page for "Intro to Testing"
    And I search for "debugging" in the channels search
    Then I should see the channel "General Discussion"
    And I should not see the channel "Project Ideas"

  Scenario: User can search for channels by comment content
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has a channel named "General Discussion"
    And the course has a channel named "Project Ideas"
    And the channel "General Discussion" has a post with a comment containing "unit testing strategies"
    And the channel "Project Ideas" has a post with a comment containing "mobile app development"
    When I am on the course page for "Intro to Testing"
    And I search for "unit testing" in the channels search
    Then I should see the channel "General Discussion"
    And I should not see the channel "Project Ideas"

  Scenario: Search matches content in both posts and comments
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has a channel named "Homework Help"
    And the course has a channel named "Project Ideas"
    And the course has a channel named "General Discussion"
    And the channel "Homework Help" has a post with content "Database assignment guidelines"
    And the channel "Project Ideas" has a post with a comment containing "database schema design"
    When I am on the course page for "Intro to Testing"
    And I search for "database" in the channels search
    Then I should see the channel "Homework Help"
    And I should see the channel "Project Ideas"
    And I should not see the channel "General Discussion"

  Scenario: Search prioritizes channel name over content matches
    Given I am signed in as a "student"
    And a course exists with department "CSCE", course code "606", and name "Intro to Testing"
    And the course has a channel named "Database Discussion"
    And the course has a channel named "General Chat"
    And the channel "General Chat" has a post with content "Looking for database help"
    When I am on the course page for "Intro to Testing"
    And I search for "database" in the channels search
    Then I should see the channel "Database Discussion"
    And I should see the channel "General Chat"

  @course_fields
  Scenario: Admin creates a course with department and course code fields
    Given I am signed in as a "admin"
    And I am on the dashboard page
    When I follow "New Course"
    Then I should see a "Department" dropdown field
    And I should see a "Course Code" field
    And I should see an "Instructor" field
    When I select "CSCE - Computer Sci & Engr" from "Department"
    And I fill in "Course Code" with "606"
    And I fill in "Name" with "Software Engineering"
    And I fill in "Instructor" with "Dr. Jane Smith"
    And I fill in "Description" with "Advanced software engineering course"
    And I press "Create Course"
    Then I should see "Course was successfully created"
    And I should see "CSCE 606"
    And I should see "Dr. Jane Smith"

  Scenario: Admin edits course department and instructor
    Given I am signed in as a "admin"
    And a course exists with department "CSCE", course code "606", and name "Software Engineering"
    And I am on the course page for "Software Engineering"
    When I follow "Edit Course"
    Then the "Department" field should contain "CSCE - Computer Sci & Engr"
    And the "Course Code" field should contain "606"
    When I select "MATH - Mathematics" from "Department"
    And I fill in "Course Code" with "608"
    And I fill in "Instructor" with "Dr. Bob Johnson"
    And I press "Update Course"
    Then I should see "Course was successfully updated"
    And I should see "MATH 608"
    And I should see "Dr. Bob Johnson"

  Scenario: Course code validation
    Given I am signed in as a "admin"
    And I am on the dashboard page
    When I follow "New Course"
    And I select "CSCE - Computer Sci & Engr" from "Department"
    And I fill in "Course Code" with ""
    And I fill in "Name" with "Software Engineering"
    And I press "Create Course"
    Then I should see "Course code can't be blank"

  Scenario: Department selection validation
    Given I am signed in as a "admin"
    And I am on the dashboard page
    When I follow "New Course"
    And I fill in "Course Code" with "606"
    And I fill in "Name" with "Software Engineering"
    And I press "Create Course"
    Then I should see "Department can't be blank"
