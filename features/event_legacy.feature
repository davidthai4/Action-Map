Feature: Legacy Features

    As a user
    I want to see extensive information about political events

Scenario: Opening up a page
    Given I am on the events page
    Then I should see "Events"
    When I click the special button for new_event
    Then I sign in with Google
    Given I am on the events page
    Then I should see "Events"
    When I click the special button for new_event
    When I fill in "event[name]" with "Sample Event Name"
    When I fill in "event[description]" with "Sample Description"
    When I press "commit"
    Given I am on the events page
    When I choose "actionmap-events-filter-county-radio"
    When I choose "actionmap-events-filter-state-radio"

Scenario: Reset Filter
    Given I am on the events page
    When I click the special button for reset_filter
  
Scenario: Profile Page
    Given I am on the profile page
