Feature: All Courses department filtering edge cases
  As a user
  I want to see helpful messages when filtering by departments with no courses
  So that I understand why no results are shown

  Background:
    Given I am signed in as a "student"
    And the following courses exist:
      | name                    | department | course_code | instructor       |
      | Software Engineering    | CSCE       | 606         | Dr. Jane Smith   |

  Scenario: User selects department with no courses
    Given I am on the all courses page
    When I select "ACCT - Accounting" from the department filter
    And I press "Filter Courses"
    Then I should see "No courses found"
    And I should see "No courses available in ACCT - Accounting department"
    And I should not see "Software Engineering"

  Scenario: User searches with department filter and gets no results
    Given I am on the all courses page
    When I select "CSCE - Computer Sci & Engr" from the department filter
    And I search for "Biology" in the courses search
    And I press "Filter Courses"
    Then I should see "No courses found"
    And I should see "No courses match"
    And I should see "Try adjusting your search or filter criteria"