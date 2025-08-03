Feature: Campaign Finances Page

    As a user
    I want to see extensive information about campaign finances

Scenario: Opening up the page
  Given I am on the home page
  When I follow "Campaign Finances Search"
  Then I should see "Campaign Finances Search"
  When I press "commit"
  Then I should not see "Top 20 Candidates"
  When I select "2010" from "cycle"
  When I select "Candidate Loan" from "category"
  When I press "commit"
  Then I should see "MCMAHON, LINDA"
