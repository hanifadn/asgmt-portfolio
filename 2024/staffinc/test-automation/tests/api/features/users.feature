@api
Feature: API Testing for Reqres

  Scenario: Validate the response of GET /api/users/2
    Given I send a GET request to "/api/users/2"
    Then I see in response field "id" containing 2