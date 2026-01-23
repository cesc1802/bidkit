---
description: Show detailed status of the active bid.
argument-hint:
---

💡

## Arguments

None required. Uses the active bid from `.active-bid` file.

## Mission

Display comprehensive status dashboard for the active bid including progress, documents, and next steps.

## Workflow

1. **Get Active Bid**
   Read `.active-bid` file. If empty, show available commands.

2. **Read Bid Contents**
   - Parse README.md for overview and client info
   - Check file existence in each subfolder
   - Get file sizes and modification dates

3. **Display Status Dashboard**
   ```
   ================================================================================
                             BID STATUS DASHBOARD
   ================================================================================

   Bid: [Name]
   Path: [Path]
   Status: [Status]
   Created: [Date]

   --------------------------------------------------------------------------------
   CLIENT INFORMATION
   --------------------------------------------------------------------------------
   Name: [value]
   Contact: [value]
   Deadline: [value]

   --------------------------------------------------------------------------------
   PROGRESS
   --------------------------------------------------------------------------------
   [x/ ] Requirements Analysis     [file info or "not started"]
   [x/ ] Architecture Design       [file info or "not started"]
   [x/ ] Tech Stack Selection      [file info or "not started"]
   [x/ ] Effort Estimation         [file info or "not started"]
   [x/ ] Proposal Generation       [file info or "not started"]

   Overall: X% complete (N of 5 phases)

   --------------------------------------------------------------------------------
   SOURCE DOCUMENTS
   --------------------------------------------------------------------------------
   [list files in source/ or "empty"]

   --------------------------------------------------------------------------------
   NEXT STEPS
   --------------------------------------------------------------------------------
   [suggested next command based on progress]

   --------------------------------------------------------------------------------
   QUICK COMMANDS
   --------------------------------------------------------------------------------
   /project:analyze-rfp    /project:design-architecture
   /project:tech-stack     /project:estimate
   /project:generate-proposal

   /bid:set <name>         /bid:list
   ================================================================================
   ```
