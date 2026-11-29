# 🐛 BUG-001: All catalog products display the same generic dog image

## 📌 Summary
When logged in as `problem_user`, all six products on the inventory page display the exact same placeholder dog image instead of their actual product photos.

## 📊 Classification
- **Severity:** Medium (UI/Visual defect affecting product identification)
- **Priority:** High
- **Environment:** Windows 10 Pro, Google Chrome (Latest)
- **Account Used:** `problem_user`

## 👣 Steps to Reproduce
1. Navigate to https://www.saucedemo.com/.
2. Enter `problem_user` in the Username field and `secret_sauce` in the Password field.
3. Click the **Login** button.
4. Observe the product images on the Inventory page.

## ✅ Expected Result
Each product should display its corresponding product image (Backpack, Bike Light, T-Shirt, Fleece Jacket, Onesie, etc.).

## ❌ Actual Result
All products display the same generic dog image (`sl-404.jpg`).

## 🖼️ Evidence
![Broken Product Images](../evidence/bug-001-broken-product-images.jpg)