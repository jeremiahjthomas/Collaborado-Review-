Feature: Course joining and enrollment
  As a student
  I want to join or follow a course
  So that I can access its channels and interact with discussions

  Background:
    Given the following courses exist:
      | name                    | department | course_code | instructor       |
      | Software Engineering    | CSCE       | 606         | Dr. Jane Smith   |
      | Data Structures         | CSCE       | 221         | Dr. Bob Johnson  |
      | Calculus I             | MATH       | 151         | Dr. Alice Brown  |

  @course_joining
  Scenario: Student can view courses without joining (read-only access)
    Given I am signed in as a "student"
    And I am on the all courses page
    When I follow "Software Engineering"
    Then I should see "Software Engineering"
    And I should see "Join Course"
    And I should not see "Leave Course"
    And I should not see "New Post"
    And I should not see "Edit Course"
    And I should not see "Delete Course"

  Scenario: Student can join a course
    Given I am signed in as a "student"
    And I am on the all courses page
    When I follow "Software Engineering"
    And I press "Join Course"
    Then I should see "Successfully joined Software Engineering"
    And I should see "Leave Course"
    And I should not see "Join Course"
    When I follow "Software Engineering - General Discussion"
    Then I should see "New Post"

  Scenario: Joined course appears on dashboard
    Given I am signed in as a "student"
    And I have joined the course "Software Engineering"
    When I am on the dashboard page
    Then I should see "Software Engineering" within the courses section
    And I should see "CSCE 606"

  Scenario: Dashboard shows only joined courses
    Given I am signed in as a "student"
    And I have joined the course "Software Engineering"
    And there is a course "Data Structures" that I have not joined
    When I am on the dashboard page
    Then I should see "Software Engineering" within the courses section
    And I should not see "Data Structures" within the courses section

  Scenario: Student can leave a course
    Given I am signed in as a "student"
    And I have joined the course "Software Engineering"
    When I am on the course page for "Software Engineering"
    And I press "Leave Course"
    Then I should see "Successfully left Software Engineering"
    And I should see "Join Course"
    And I should not see "Leave Course"
    And I should not see "New Post"

  Scenario: Left course disappears from dashboard
    Given I am signed in as a "student"
    And I have joined the course "Software Engineering"
    And I am on the course page for "Software Engineering"
    When I press "Leave Course"
    And I am on the dashboard page
    Then I should not see "Software Engineering" within the courses section

  Scenario: Student has read-only access after leaving course
    Given I am signed in as a "student"
    And I have joined the course "Software Engineering"
    And I leave the course "Software Engineering"
    When I am on the course page for "Software Engineering"
    Then I should see "Software Engineering"
    And I should see "Join Course"
    And I should not see "Leave Course"
    And I should not see "New Post"

  Scenario: Student cannot join course twice
    Given I am signed in as a "student"
    And I have joined the course "Software Engineering"
    When I am on the course page for "Software Engineering"
    Then I should see "Leave Course"
    And I should not see "Join Course"

  Scenario: Admin views show management options regardless of enrollment
    Given I am signed in as a "admin"
    When I am on the course page for "Software Engineering"
    Then I should see "Edit Course"
    And I should see "Delete Course"
    And I should not see "Join Course"
    And I should not see "Leave Course"
    When I follow "Software Engineering - General Discussion"
    Then I should see "New Post"

  Scenario: Moderator views show interaction options regardless of enrollment
    Given I am signed in as a "moderator"
    When I am on the course page for "Software Engineering"
    Then I should not see "Join Course"
    And I should not see "Leave Course"
    And I should not see "Edit Course"
    And I should not see "Delete Course"
    When I follow "Software Engineering - General Discussion"
    Then I should see "New Post"

  @upvoting_access
  Scenario: Student can upvote posts only after joining course
    Given I am signed in as a "student"
    And the course "Software Engineering" has a post titled "Test Post"
    And I am on the course page for "Software Engineering"
    When I follow "Software Engineering - General Discussion"
    Then I should see "You must join the course to view its channels"
    When I join the course "Software Engineering"
    And I am on the course page for "Software Engineering"
    And I follow "Software Engineering - General Discussion"
    Then I should see "Test Post"
    And I should see upvote buttons

  Scenario: Student can comment on posts only after joining course
    Given I am signed in as a "student"
    And the course "Software Engineering" has a post titled "Test Post"
    And I am on the course page for "Software Engineering"
    When I follow "Software Engineering - General Discussion"
    Then I should see "You must join the course to view its channels"
    When I join the course "Software Engineering"
    And I am on the course page for "Software Engineering"
    And I follow "Software Engineering - General Discussion"
    Then I should see "Test Post"
    And I should see "Comments"

  Scenario: Empty dashboard when no courses joined
    Given I am signed in as a "student"
    When I am on the dashboard page
    Then I should see "No courses yet"
    And I should see "You're not enrolled in any courses"