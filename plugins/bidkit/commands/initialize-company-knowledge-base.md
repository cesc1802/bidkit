---
description: Initialize company knowledge base (company-profile/) for RFI responses
argument-hint: 
---

💡💡

Activate `rfi-response` skill.

## Mission

Create the company knowledge base directory structure with templates for the user to fill in. This is a one-time setup that enables all future RFI responses.

## Workflow

1. **Check Existing**
   - Check if `company-profile/` already exists at project root
   - If exists, show current state and ask before overwriting

2. **Create Structure**
   Follow `references/company-profile-template.md` to create:

   ```
   company-profile/
   ├── overview.md
   ├── capabilities.md
   ├── domain-experience.md
   ├── team-profiles.md
   ├── methodologies.md
   ├── certifications.md
   ├── engagement-models.md
   ├── rate-cards.md
   ├── legal-templates.md
   └── case-studies/
       └── README.md (instructions for adding case studies)
   ```

3. **Pre-populate Templates**
   - Each file gets the template structure from the reference
   - Include placeholder text with `[TODO: ...]` markers
   - Add ITO-specific sections (1000-employee scale)

4. **Generate Status Report**
   Show what was created and what needs to be filled in.

## Output

```
Company Knowledge Base initialized at company-profile/

Files created:
  ✓ overview.md          [TODO: 12 fields to fill]
  ✓ capabilities.md      [TODO: tech matrix to populate]
  ✓ domain-experience.md [TODO: industry verticals]
  ✓ team-profiles.md     [TODO: org structure]
  ✓ methodologies.md     [TODO: SDLC practices]
  ✓ certifications.md    [TODO: cert details]
  ✓ engagement-models.md [TODO: pricing models]
  ✓ rate-cards.md        [TODO: rate table]
  ✓ legal-templates.md   [TODO: standard terms]
  ✓ case-studies/        [empty — add case studies]

Next: Fill in each file with your company data.
Then run /bidkit:analyze-rfi-document to start responding to RFIs.
```