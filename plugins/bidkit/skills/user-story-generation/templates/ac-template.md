# Acceptance Criteria Template

Write minimum 3 scenarios per user story: happy path, edge case, negative case.

## Happy Path

```gherkin
Scenario: {Descriptive name for the standard successful flow}
  Given {precondition — system state before action}
  And {additional context if needed}
  When {user action or system trigger}
  Then {expected successful outcome}
  And {additional verification if needed}
```

## Edge Case

```gherkin
Scenario: {Descriptive name for boundary or alternative path}
  Given {precondition — boundary state or unusual but valid input}
  And {additional context if needed}
  When {user action at boundary}
  Then {expected outcome for this edge case}
  And {additional verification if needed}
```

## Negative Case

```gherkin
Scenario: {Descriptive name for error or invalid input handling}
  Given {precondition — state that will trigger error path}
  And {additional context if needed}
  When {user action with invalid input or forbidden operation}
  Then {expected error response or prevention}
  And {system remains in consistent state}
```

## Guidelines

- Use concrete values: `"user@example.com"` not `"valid email"`
- One behavior per scenario — don't combine multiple checks
- Write from the user's perspective, not the developer's
- Include data setup in Given steps, not assumptions
