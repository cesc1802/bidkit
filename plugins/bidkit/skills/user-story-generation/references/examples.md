# User Story Examples

Complete examples across IT/Software domains, each with story, INVEST summary, and Gherkin AC.

---

## 1. E-commerce: Product Filtering

### US-001: Filter Products by Price Range

**Epic:** Product Search
**Priority:** P1
**Source:** FR-012

> As a **shopper**, I want **to filter products by price range**, so that **I only see items within my budget**.

**INVEST:** All pass. Independent (works without other filters), Small (single filter type), Testable (verify filter results match range).

#### Acceptance Criteria

```gherkin
Scenario: Filter products within a valid price range
  Given the catalog contains products priced at $10, $25, $50, $75, and $100
  When the shopper sets the price filter to $20 - $60
  Then only products priced at $25 and $50 are displayed
  And the result count shows "2 products"

Scenario: Filter with minimum price equal to maximum price
  Given the catalog contains products priced at $10, $25, $50
  When the shopper sets both min and max price to $25
  Then only the product priced at $25 is displayed

Scenario: Filter with no matching products
  Given the catalog contains products priced at $10, $25, $50
  When the shopper sets the price filter to $200 - $300
  Then no products are displayed
  And a message reads "No products found in this price range"
```

---

## 2. SaaS Dashboard: Team Usage Analytics

### US-002: View Team Usage Analytics

**Epic:** Admin Dashboard
**Priority:** P1
**Source:** FR-024

> As an **admin**, I want **to view team usage analytics for the past 30 days**, so that **I can identify underutilized licenses and optimize costs**.

**INVEST:** All pass. Valuable (cost optimization), Estimable (defined time range and metrics), Testable (specific data points to verify).

#### Acceptance Criteria

```gherkin
Scenario: Display usage summary for active team
  Given the admin's team has 10 members with activity in the past 30 days
  When the admin opens the Usage Analytics page
  Then a summary shows total active users, average sessions per user, and total hours logged
  And a chart displays daily active users over the 30-day period

Scenario: Highlight inactive members
  Given 3 of 10 team members have not logged in for 30 days
  When the admin views the usage breakdown table
  Then inactive members are flagged with an "Inactive" badge
  And a recommendation reads "3 licenses may be unused"

Scenario: No data available for new team
  Given the admin's team was created yesterday with 5 members and no activity
  When the admin opens the Usage Analytics page
  Then the chart shows "No usage data available yet"
  And the summary displays zeros for all metrics
```

---

## 3. REST API: Paginated Responses

### US-003: Paginated API Responses

**Epic:** API Design
**Priority:** P0
**Source:** FR-008

> As an **API consumer**, I want **paginated responses on list endpoints**, so that **I can efficiently retrieve large datasets without timeout or memory issues**.

**INVEST:** All pass. Independent (pagination is self-contained), Small (standard pattern), Negotiable (page size and cursor style flexible).

#### Acceptance Criteria

```gherkin
Scenario: Retrieve first page of results with default page size
  Given the database contains 150 user records
  When the client sends GET /api/v1/users without pagination parameters
  Then the response returns 20 records (default page size)
  And the response includes "totalCount": 150, "page": 1, "pageSize": 20, "totalPages": 8

Scenario: Retrieve a specific page
  Given the database contains 150 user records
  When the client sends GET /api/v1/users?page=3&pageSize=50
  Then the response returns records 101-150 (50 records)
  And "page": 3, "totalPages": 3

Scenario: Request page beyond available data
  Given the database contains 150 user records
  When the client sends GET /api/v1/users?page=99
  Then the response returns an empty data array
  And "totalCount": 150, "page": 99, "totalPages": 8
```

---

## 4. Mobile App: Offline Document Access

### US-004: Offline Access to Recent Documents

**Epic:** Offline Mode
**Priority:** P1
**Source:** FR-031

> As a **mobile user**, I want **offline access to my 10 most recent documents**, so that **I can continue working without internet connectivity**.

**INVEST:** All pass. Valuable (unblocks offline productivity), Estimable (scoped to 10 docs), Small (sync + local cache), Testable (verifiable offline behavior).

#### Acceptance Criteria

```gherkin
Scenario: Documents available offline after sync
  Given the user has 15 documents and last synced 2 hours ago
  And the device goes offline
  When the user opens the Documents screen
  Then the 10 most recently modified documents are available for viewing
  And a banner reads "Offline mode — showing cached documents"

Scenario: Edits saved locally and synced when online
  Given the user is offline and edits a cached document
  When the device reconnects to the internet
  Then the local edits are synced to the server
  And a confirmation reads "Changes synced successfully"

Scenario: Attempting to open a non-cached document offline
  Given the user is offline
  When the user tries to open a document not in the recent 10
  Then a message reads "This document is not available offline"
  And the user is offered to add it to offline favorites for next sync
```

---

## 5. Authentication: Password Reset via Email

### US-005: Reset Password via Email

**Epic:** Authentication
**Priority:** P0
**Source:** FR-003

> As a **user**, I want **to reset my password via a link sent to my registered email**, so that **I can regain access to my account if I forget my password**.

**INVEST:** All pass. Independent (no dependency on other auth stories), Small (single flow), Testable (clear email + reset steps).

#### Acceptance Criteria

```gherkin
Scenario: Successful password reset flow
  Given a registered user with email "user@example.com"
  When the user clicks "Forgot Password" and enters "user@example.com"
  Then an email with a reset link is sent within 60 seconds
  And the link expires after 24 hours
  And clicking the link opens a form to set a new password

Scenario: Reset request for unregistered email
  Given no account exists for "unknown@example.com"
  When someone enters "unknown@example.com" on the reset page
  Then the same success message is shown ("If this email is registered, you'll receive a reset link")
  And no email is sent (prevents user enumeration)

Scenario: Using an expired reset link
  Given the user received a reset link 25 hours ago
  When the user clicks the expired link
  Then a message reads "This reset link has expired"
  And a button offers to request a new reset link
```
