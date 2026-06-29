---
description: Prepare client presentation and defense materials
argument-hint: "[executive|technical|demo]"
---

💡💡
Activate `client-presentation` skill.

## Engine Preamble
Read `${CLAUDE_PLUGIN_ROOT}/core/contract-behavior.md` and enforce prerequisites for this command
(`prepare-presentation`) from `${CLAUDE_PLUGIN_ROOT}/core/contract.yaml` before doing any work. Stop with the
standard missing-prerequisite message if a required artifact is absent.

## Arguments
- $ARG1 = Presentation type: `executive` (15-20 min pitch), `technical` (45-60 min defense), `demo` (30-45 min walkthrough)

## Mission
Prepare compelling presentation materials for client meetings, including slide outlines, key messages, and Q&A preparation.

## Workflow

1. **Analyze Context**
   - Read proposal and architecture from active bid
   - Read `analysis/glossary.md` and use the bid's canonical Ubiquitous Language in all slides, messages, and Q&A responses
   - Identify presentation audience and their concerns
   - Determine key messages to convey

2. **Create Presentation Plan**
   - Outline slides based on presentation type
   - Identify key visuals and diagrams needed
   - Define timing for each section

3. **Prepare Q&A**
   - Anticipate top 10-20 questions by audience type
   - Prepare concise, compelling responses
   - Identify potential objections and handling strategies

4. **Generate Materials**
   - Slide outline with key messages
   - Diagrams in Mermaid format
   - Leave-behind summary document
   - Q&A response guide

## Presentation Types

### Executive (15-20 min)
**Audience:** CxO, Business Decision Makers
**Focus:** Business value, ROI, risk mitigation

### Technical (45-60 min)
**Audience:** Technical Evaluators, IT Team
**Focus:** Architecture, feasibility, risk management

### Demo (30-45 min)
**Audience:** End Users, Product Owners
**Focus:** User experience, functionality

## Output Requirements

- Format: Presentation plan, slide outline, Q&A guide
- Location: `{active-bid}/presentation/`
- Quality: Client-ready materials with professional tone

## Decision Gate

- **Gate 6 ("Client bought-in?")**: Presentation successful, client ready to proceed

## Error Handling

- If no proposal exists: Prompt to complete proposal first
- If type not specified: Ask user to select presentation type
- If missing audience info: Use AskUserQuestion to clarify

## Notes

- Tailor depth to audience (executives want headlines, technical teams want details)
- Always end with clear next steps and call to action
- Follow up within 24 hours of presentation
