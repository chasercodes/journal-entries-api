# Backend - Journal Entries API

## Overview
This is the **backend API** for the Journal Entries Application, built with **Ruby on Rails**. It provides an API for aggregating financial transactions into **monthly journal entries** following **double-entry accounting** principles.

## Tech Stack
- **Framework**: Ruby on Rails (API-only)
- **Database**: PostgreSQL
- **CSV Processing**: Ruby CSV library
- **API Communication**: JSON responses
- **CORS Handling**: `rack-cors` middleware

## Setup Instructions

### Prerequisites
Ensure you have the following installed:
- **Ruby** (3.0+ recommended)
- **Rails** (7.0+ recommended)
- **PostgreSQL**

### Backend Setup (Rails API)
1. Clone the repository:
   ```bash
   git clone <repository-url>
   cd journal_entries_api
   ```
2. Install dependencies:
   ```bash
   bundle install
   ```
3. Create and migrate the database:
   ```bash
   rails db:create
   rails db:migrate
   ```
4. Import data from CSV:
   ```bash
   rails import:orders_and_payments
   ```
5. Start the Rails server:
   ```bash
   rails s
   ```

### API Endpoints
- **Fetch aggregated journal entries by month:**
  ```http
  GET /journal_entries?month=YYYY-MM
  ```

### Implementation Decisions
- Used **Rails API-only** mode for a clean separation of concerns.
- Used **PostgreSQL** for structured storage and aggregation of financial data.
- Implemented **JournalEntryService** for modular data aggregation.
- **CORS handling** was configured using `rack-cors` middleware to allow frontend access.

### Data Aggregation Assumptions
- Each **order is processed individually** before aggregation.
- **Orders within the same month** are aggregated into a **single journal entry**.
- **Multiple payments** for an order are summed into a single amount.
- **Debits and credits are balanced** to adhere to **double-entry accounting**.