Feature: User Authentication
  As a SauceDemo customer
  I want to log in and log out of my account
  So that I can securely access the product catalog

  Background:
    Given the user is on the SauceDemo login page

  @smoke @positive
  Scenario: Successful login with valid credentials
    When the user enters "standard_user" in the username field
    And enters "secret_sauce" in the password field
    And clicks the "Login" button
    Then the user should be redirected to the Inventory page
    And the page title "Products" should be displayed

  @negative
  Scenario: Login attempt with a locked out user
    When the user enters "locked_out_user" in the username field
    And enters "secret_sauce" in the password field
    And clicks the "Login" button
    Then an error message "Epic sadface: Sorry, this user has been locked out." should be displayed
    And the user should remain on the login page

  @negative
  Scenario Outline: Login attempt with invalid or empty credentials
    When the user enters "<username>" in the username field
    And enters "<password>" in the password field
    And clicks the "Login" button
    Then an error message "<error_message>" should be displayed

    Examples:
      | username      | password       | error_message                                                             |
      | standard_user | wrong_password | Epic sadface: Username and password do not match any user in this service |
      | invalid_user  | secret_sauce   | Epic sadface: Username and password do not match any user in this service |
      |               | secret_sauce   | Epic sadface: Username is required                                        |
      | standard_user |                | Epic sadface: Password is required                                        |

  @positive
  Scenario: Successful logout from the application
    Given the user is logged in as "standard_user"
    When the user opens the navigation menu
    And clicks on "Logout"
    Then the user should be redirected back to the login page