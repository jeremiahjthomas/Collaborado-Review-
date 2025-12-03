Feature: All Courses page
  As a user
  I want to view all courses with filtering and search capabilities
  So that I can easily find and browse available courses

  Background:
    Given I am signed in as a "student"
    And the following courses exist:
      | name                    | department | course_code | instructor       |
      | Software Engineering    | CSCE       | 606         | Dr. Jane Smith   |
      | Data Structures         | CSCE       | 221         | Dr. Bob Johnson  |
      | Calculus I             | MATH       | 151         | Dr. Alice Brown  |
      | Physics I              | PHYS       | 206         | Dr. Mike Wilson  |
      | English Composition    | ENGL       | 104         | Dr. Sara Davis   |

  @all_courses
  Scenario: User navigates to All Courses page from dashboard
    Given I am on the dashboard page
    When I follow "View All Courses"
    Then I should see "All Courses"
    And I should see "Software Engineering"
    And I should see "Data Structures"
    And I should see "Calculus I"
    And I should see "Physics I"
    And I should see "English Composition"

  Scenario: User can filter courses by department
    Given I am on the all courses page
    Then I should see a "Department" filter dropdown
    When I select "CSCE - Computer Sci & Engr" from the department filter
    And I press "Filter Courses"
    Then I should see "Software Engineering"
    And I should see "Data Structures"
    And I should not see "Calculus I"
    And I should not see "Physics I"
    And I should not see "English Composition"

  Scenario: User can search courses by name
    Given I am on the all courses page
    Then I should see a search box for courses
    When I search for "Engineering" in the courses search
    Then I should see "Software Engineering"
    And I should not see "Data Structures"
    And I should not see "Calculus I"
    And I should not see "Physics I"
    And I should not see "English Composition"

  Scenario: User can search courses by instructor
    Given I am on the all courses page
    When I search for "Bob Johnson" in the courses search
    Then I should see "Data Structures"
    And I should not see "Software Engineering"
    And I should not see "Calculus I"

  Scenario: User can combine department filter and search
    Given I am on the all courses page
    When I select "MATH - Mathematics" from the department filter
    And I search for "Calculus" in the courses search
    And I press "Filter Courses"
    Then I should see "Calculus I"
    And I should not see "Software Engineering"
    And I should not see "Data Structures"
    And I should not see "Physics I"

  Scenario: Empty search shows all courses
    Given I am on the all courses page
    When I search for "" in the courses search
    And I press "Filter Courses"
    Then I should see "Software Engineering"
    And I should see "Data Structures"
    And I should see "Calculus I"
    And I should see "Physics I"
    And I should see "English Composition"

  Scenario: No courses match search criteria
    Given I am on the all courses page
    When I search for "Nonexistent Course" in the courses search
    Then I should see "No courses found"
    And I should not see "Software Engineering"
    And I should not see "Data Structures"

  Scenario: Clear filter shows all courses
    Given I am on the all courses page
    And I have filtered courses by department "CSCE"
    When I follow "Clear Filters"
    Then I should see "Software Engineering"
    And I should see "Data Structures" 
    And I should see "Calculus I"
    And I should see "Physics I"
    And I should see "English Composition"