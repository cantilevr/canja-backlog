---
id: CANJA-433
title: The old server and buckets are deleted
status: Done
assignee: []
created_date: '2026-12-26T18:52:46Z'
updated_date: '2026-12-28T19:58:52Z'
field_updated_at:
  status: '2026-12-28T19:58:52.989Z'
  content: '2026-12-28T19:58:52.989Z'
labels:
  - canja-infra
dependencies:
  - CANJA-432
type: chore
ordinal: 354000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
  - at: '2026-12-28T19:45:26Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T19:58:04Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T19:58:52Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
After at least a week on canja-server with its backups working. Everything to delete is listed as it is that day, and only what the user approves is deleted: `lume-server`, its certificate authorities and tokens, and the buckets `lume-files`, `lume-db-backups` and `lume-terraform-state`.

It takes more than one landing: the server's delete protection and the certificates' `prevent_destroy` are turned off first, and a bucket is emptied before it is deleted. The last dump is kept as long as the user wants it.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Only canja-server and the canja-* buckets are left, with nothing deleted that the user didn't approve
- [x] #2 Production ran throughout, and the last plan shows no change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Remove from Terraform, so that the apply deletes them: `lume-server` with its disk, `lume-firewall`, that server's certificate authorities, keys and admin certificate, the output `kubeconfig`, and the buckets `lume-files` and `lume-db-backups` with their rules and tokens.
- `lume-terraform-state` isn't in Terraform: the user deletes it in Cloudflare.
- `hetzner.tf` describes one server, so its loops over two clusters go.
- Update `docs/README.md`.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- **Agreed with the user on 2026-12-28, in place of the task's text:** no week's wait. Production had been on `canja-server` for about an hour, its backups worked, and one had been restored and compared. After this, there is no way back to `lume-server`.
- **One landing, not two.** `prevent_destroy` goes with the block that holds it. Hetzner refuses to delete a protected server, and the provider's docs say it lifts the protection but its code doesn't (1.71.0; hetznercloud/terraform-provider-hcloud#1206). So the user turns off `lume-server`'s delete and rebuild protection in Hetzner's console just before the landing, and the plan is run again to show `delete_protection = false`. Any other apply on `main` in between would turn it back on.
- R2 refuses to delete a bucket that holds anything, so the user empties both first. `lume-db-backups` holds the only copy of the last dump, `dumps/last.dump`: it is copied elsewhere first if the user wants to keep it.
- `canja-server`'s user data renders the same as before, compared with made-up keys. Terraform ignores changes to it anyway.
- The SSH key `lume-admin` stays, since `canja-server` has it. Its name is CANJA-440's.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/77
<!-- SECTION:FINAL_SUMMARY:END -->
