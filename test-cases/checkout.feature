Feature: Checkout Flow
  As a SauceDemo customer
  I want to complete the checkout process
  So that I can purchase the items in my shopping cart

  Background:
    Given the user is logged in as "standard_user"
    And the user has "Sauce Labs Backpack" in the shopping cart
    And the user is on the Checkout Information page

  @smoke @positive
  Scenario: Complete a purchase successfully
    When the user fills in First Name with "John"
    And fills in Last Name with "Doe"
    And fills in Postal Code with "12345"
    And clicks the "Continue" button
    Then the user should be redirected to the Checkout Overview page
    And the item "Sauce Labs Backpack", item total, tax, and final total should be displayed
    When the user clicks the "Finish" button
    Then the confirmation message "Thank you for your order!" should be displayed

  @negative
  Scenario Outline: Checkout form validation for missing required fields
    When the user fills in First Name with "<first_name>"
    And fills in Last Name with "<last_name>"
    And fills in Postal Code with "<postal_code>"
    And clicks the "Continue" button
    Then an error message "<error_message>" should be displayed

    Examples:
      | first_name | last_name | postal_code | error_message                  |
      |            | Doe       | 12345       | Error: First Name is required  |
      | John       |           | 12345       | Error: Last Name is required   |
      | John       | Doe       |             | Error: Postal Code is required |

  @positive
  Scenario: Cancel checkout from the Overview page
    Given the user has filled valid checkout information and clicked "Continue"
    When the user clicks the "Cancel" button on the Checkout Overview page
    Then the user should be redirected back to the Inventory page
    And the shopping cart badge should still display "1"