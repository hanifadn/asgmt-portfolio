# Test Cases for Staffinc Homepage

Feature: Staffinc Homepage Testing

  # Test Case 1: Test Page Load with unsupported browser
  Scenario: Browser compatibility check
    Given I open the Staffinc homepage on an unsupported browser
    When the page loads
    Then I should see a warning or prompt to use a compatible browser

  # Test Case 2: Navigate to unavailable page
  Scenario: Navigation to unavailable page
    Given I manually enter the URL "https://staffinc.co/nonexistentpage"
    When I press Enter
    Then I should see a 404 error page or a custom "Tidak ada hasil yang ditemukan :(" message

  # Test Case 3: Search functionality with an edge case
  Scenario: Search functionality with an edge case
    Given I am on the Staffinc homepage
    When I search for "nonexistent123*&%"
    Then I should see a message like "No results found"

  # Test Case 4: Test Page Load with Disabled JavaScript
  Scenario: Loading Staffinc homepage with JavaScript disabled
    Given I have disabled JavaScript in my browser
    When I navigate to the Staffinc homepage
    Then the page should load with a fallback message or search input visible

  # Test Case 5: Ensure Accessibility Features Work
  Scenario: User navigates Staffinc homepage using keyboard only
    Given I am on the Staffinc homepage
    When I use the "Tab" key to navigate through interactive elements
    Then I should be able to focus on the search box, "Cari di Staffinc..." button, and links
    And I should be able to perform a search using the keyboard only