# 🐛 BUG-002: Checkout blocked because Last Name field cannot be filled

## 📌 Summary
When logged in as `problem_user`, typing into the **Last Name** input field during checkout does not populate the field (it overwrites the First Name field instead), preventing the user from completing a purchase.

## 📊 Classification
- **Severity:** Critical (Blocker)
- **Priority:** High
- **Environment:** Windows 10 Pro, Google Chrome (Latest)
- **Account Used:** `problem_user`

## 👣 Steps to Reproduce
1. Log in using `problem_user` / `secret_sauce`.
2. Add any available item to the cart and navigate to the Shopping Cart.
3. Click **Checkout**.
4. Fill in the **First Name** field (e.g., `John`).
5. Attempt to type a value into the **Last Name** field (e.g., `Doe`).
6. Fill in the **Zip/Postal Code** field (e.g., `12345`) and click **Continue**.

## ✅ Expected Result
The **Last Name** field should accept text input normally, allowing the user to proceed to Checkout Step Two (Overview).

## ❌ Actual Result
The **Last Name** field remains empty (typed characters overwrite the First Name field), and clicking **Continue** triggers the error: `Error: Last Name is required`.

## 🖼️ Evidence
![Checkout Last Name Error](../evidence/bug-002-checkout-lastname-blocked.gif
)