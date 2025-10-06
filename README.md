# 📦 Invoice App

# 📦 Invoice App

[![RSpec Tests](https://github.com/antimasingh070/invoice_app/actions/workflows/rspec.yml/badge.svg)](https://github.com/antimasingh070/invoice_app/actions)
[![codecov](https://codecov.io/gh/antimasingh070/invoice_app/branch/main/graph/badge.svg)](https://codecov.io/gh/antimasingh070/invoice_app)

A simple Ruby on Rails 7 application that manages **Invoices** and **Payments**.  
Each invoice can have multiple payments and supports partial payments.  
All monetary values are stored in **pennies (integer)** internally but displayed in **dollars** for user-facing operations.

---

## 🧠 Key Features

- Invoices and payments modeled with ActiveRecord associations  
- Payments can be made via `cash`, `check`, or `charge`  
- Supports partial and full payments  
- Validation and error handling for invalid payment methods  
- Tested using **RSpec**  
- CI/CD integrated via **GitHub Actions**

---

## ⚙️ Tech Stack

| Category | Technology |
|-----------|-------------|
| Language | Ruby 3.2 |
| Framework | Rails 7.x |
| Database | PostgreSQL |
| Testing | RSpec |
| CI/CD | GitHub Actions |

---
