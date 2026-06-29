---
description: Create a new bid folder with standardized structure.
argument-hint: "<project-name>"
---

💡

## Arguments

- `$PROJECT_NAME` = $ARGUMENTS (required)

## Mission

Create a new bid folder with standardized structure for organizing proposal documents.

## Workflow

1. **Validate Input**
   - Require project name argument
   - Convert to lowercase kebab-case
   - Remove special characters except hyphens

2. **Create Folder Structure**
   ```
   bids/bid-YYYY-MM-DD-<project-name>/
   ├── README.md
   ├── source/
   ├── analysis/
   ├── architecture/
   ├── estimates/
   └── proposal/
   ```

3. **Initialize README.md**
   ```markdown
   # Bid: <Project Name>

   **Created:** YYYY-MM-DD
   **Status:** Draft

   ## Overview
   [Brief description]

   ## Client
   - **Name:**
   - **Contact:**
   - **Deadline:**

   ## Progress
   - [ ] Ubiquitous Language (Glossary)
   - [ ] Requirements Analysis
   - [ ] Architecture Design
   - [ ] Tech Stack Selection
   - [ ] Effort Estimation
   - [ ] Proposal Generation
   ```

4. **Set as Active Bid**
   Write path to `.active-bid` file in project root

5. **Confirm Creation**
   Show created path and next steps
