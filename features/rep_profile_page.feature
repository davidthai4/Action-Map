Feature: Display Representative's Profile Page

    As a user
    I want to see extensive information about my representatives
    and politicians across the United States

Scenario: Opening up a page
  Given I am on the home page
  Then I should see "National Map"
  When I click the state CA

Scenario: Search page
  Given I am on the search page
  When I fill in "address" with "Los Angeles"
  When I press "commit"
  Then I should see "Mayor of Los Angeles"
  When I follow "Karen Bass"
  Then I should see "Mayor of Los Angeles"
  Then I should not see "President of the United States"

Scenario: News page
  Given I am on the search page
  When I fill in "address" with "Alameda"
  When I press "commit"
  Then I should see "Alameda County Assessor"
  When I click the news for Joseph R. Biden
  Then I should see "Listing News Articles for"

Scenario: Google Sign in
  Given I am on the search page
  When I fill in "address" with "Alameda"
  When I press "commit"
  When I click the news for Joseph R. Biden
  Then I click add news
  Then I sign in with Google

Scenario: GitHub Sign in
  Given I am on the search page
  When I fill in "address" with "Alameda"
  When I press "commit"
  When I click the news for Joseph R. Biden
  Then I click add news
  Then I sign in with GitHub