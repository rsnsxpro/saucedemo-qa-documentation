Feature: Shopping Cart Management
  As a SauceDemo customer
  I want to add and remove items from my shopping cart
  So that I can manage my order before checkout

  Background:
    Given the user is logged in as "standard_user"
    And the user is on the Inventory page

  @smoke @positive
  Scenario: Add a single product to the shopping cart
    When the user clicks "Add to cart" on "Sauce Labs Backpack"
    Then the button text should change to "Remove"
    And the shopping cart badge should display "1"

  @positive
  Scenario: Add multiple products to the shopping cart
    When the user adds "Sauce Labs Backpack" to the cart
    And adds "Sauce Labs Bike Light" to the cart
    And adds "Sauce Labs Bolt T-Shirt" to the cart
    Then the shopping cart badge should display "3"
    And all 3 products should be listed on the Shopping Cart page

  @positive
  Scenario: Remove a product from the Inventory page
    Given the user has added "Sauce Labs Backpack" to the cart
    When the user clicks "Remove" on "Sauce Labs Backpack"
    Then the button text should change back to "Add to cart"
    And the shopping cart badge should not be visible

  @positive
  Scenario: Remove a product from the Shopping Cart page
    Given the user has added "Sauce Labs Backpack" to the cart
    And the user navigates to the Shopping Cart page
    When the user clicks "Remove" next to "Sauce Labs Backpack"
    Then "Sauce Labs Backpack" should no longer appear in the cart list
    And the shopping cart badge should not be visible

  @positive
  Scenario: Cart items persist across page navigation
    Given the user has added "Sauce Labs Fleece Jacket" to the cart
    When the user opens the details page of "Sauce Labs Onesie"
    And returns to the Inventory page
    Then the shopping cart badge should still display "1"