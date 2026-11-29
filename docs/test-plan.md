# 📋 Test Plan - SauceDemo E-Commerce

## 1. Objective
Validate the core functional flows, UI behavior, and error handling of the [SauceDemo](https://www.saucedemo.com/) web application, ensuring that critical user journeys (authentication, catalog browsing, cart management, and checkout) work as expected.

## 2. Scope

### In Scope
- **Authentication:** Valid login, invalid credentials, empty fields, locked user, and logout.
- **Product Catalog:** Product listing, product details page, and sorting options (Name A-Z, Z-A, Price Low-High, High-Low).
- **Shopping Cart:** Adding items, removing items, cart badge counter, and cart persistence across pages.
- **Checkout Flow:** Form validation (First Name, Last Name, Postal Code), order overview, price/tax calculation, and order confirmation.

### Out of Scope
- Performance, load, and stress testing.
- Security and penetration testing.
- Cross-browser testing on legacy browsers (e.g., Internet Explorer).

## 3. Test Strategy & Types
- **Exploratory Testing:** Initial discovery using standard and error-prone user profiles.
- **Functional Testing:** Verification of positive and negative scenarios documented in BDD/Gherkin.
- **Regression & Sanity Checks:** Re-checking critical flows after identifying defects.

## 4. Test Environment
- **Application URL:** https://www.saucedemo.com/
- **Operating System:** Windows 10 Pro
- **Browser:** Google Chrome (latest stable)
- **Test Accounts:** `standard_user`, `locked_out_user`, `problem_user`, `error_user`

## 5. Entry & Exit Criteria
- **Entry Criteria:** Application URL is accessible and test accounts are active.
- **Exit Criteria:** All planned BDD scenarios are executed, visual evidence is captured, and discovered defects are documented with clear reproduction steps.

## 6. Deliverables
- Test Plan (`docs/test-plan.md`)
- BDD Test Scenarios (`test-cases/*.feature`)
- Bug Reports (`bug-reports/*.md`)
- Visual Evidence (`evidence/`)

---
**Author:** BugWarden