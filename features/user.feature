Feature: Basic user creation
  As a developer
  I want to verify that a user can be created in the test environment
  So that the Cucumber setup works

  Scenario: create a user record
    Given I create a user with netid "alice" and email "alice@example.com"
    Then there should be 1 user with netid "alice"
