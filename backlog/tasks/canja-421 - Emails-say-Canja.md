---
id: CANJA-421
title: Emails say Canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-28T13:46:27Z'
field_updated_at:
  status: '2026-12-28T13:46:27.170Z'
  content: '2026-12-28T13:46:27.170Z'
labels:
  - canja-api
dependencies:
  - CANJA-412
type: chore
ordinal: 342000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
  - at: '2026-12-28T13:34:16Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T13:46:02Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T13:46:27Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The invitation and sign-in emails say Canja where they say lume, in both languages: subject, text, button and footer. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-api `docs/modules/notification/emails.md`.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Neither email says lume, in either language, and the Portuguese agrees with a feminine name
- [x] #2 The Portuguese and English emails, built and read in a local inbox, link to the address the API is set to
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The sign-in and invite emails say Canja where they say lume, in both languages: subject, heading, text, button, footer, and the name at the top of the layout. In Portuguese it is feminine (doc-47): "na Canja", "Boas-vindas à Canja".
- Nothing else in the copy changes, nor the look: the form of address stays as it is.
- The tests that assert the copy, and `docs/modules/notification/emails.md`, follow.
- Send both emails in both languages from a local API to a local inbox, and read their text and their links.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The name at the top of the layout is "Canja", with a capital: it is text, and doc-47 keeps lowercase for the logo.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/166
<!-- SECTION:FINAL_SUMMARY:END -->
