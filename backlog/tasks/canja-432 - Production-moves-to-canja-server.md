---
id: CANJA-432
title: Production moves to canja-server
status: Done
assignee: []
created_date: '2026-12-26T18:52:46Z'
updated_date: '2026-12-28T18:56:12Z'
field_updated_at:
  status: '2026-12-28T18:56:12.368Z'
  content: '2026-12-28T18:56:12.368Z'
labels:
  - canja-infra
dependencies:
  - CANJA-438
  - CANJA-439
type: chore
ordinal: 353000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
  - at: '2026-12-28T18:21:27Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T18:54:21Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T18:56:12Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The move itself, with production offline for a few hours, as the user agreed. Each step is checked before the next, and the user runs what changes a cluster or needs the age key:

1. CANJA-438 lands: the API and Cellar stop.
2. The rows of every table are counted. A last backup is made, and a dump without owners or grants (`--no-owner --no-privileges`), kept in the backups bucket.
3. Argo CD's application controller on the old server is scaled to 0, then the server is switched off. It isn't deleted.
4. CANJA-439 merges and lands, and the user runs `bootstrap/apply.sh` on canja-server.
5. The dump is restored into the empty `canja` database as `canja_owner`, who must own everything: erasing history and seeing past row security depend on it.
6. This task's pull request, prepared before step 1, sets the API's and Cellar's replicas back to 1, and lands.

**The way back**, in this order:

1. Switch canja-server off: it serves the same tunnel and follows the same `main`.
2. On `main`, undo CANJA-439 and set the replicas to 1, but keep CANJA-438's `removed` blocks and the `canja-db-backups` bucket.
3. Switch the old server on and run the apply again, since the one from the push fails while that server is off.
4. Start its Argo CD controller.

What was written on canja-server since would be lost, so the checks are made at once.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Every table has the same number of rows as when the API stopped
- [x] #2 Signing in, changing a wine, a catalogue, a photo upload and an agent work, and the change is in the history
- [x] #3 Every metric and label an alert's query reads has data from canja-server, apart from failed job runs, which exist only once a job has failed; logs and uptime checks arrive
- [x] #4 A backup made on canja-server is restored to a scratch database and read
- [x] #5 The old server is off, with its disk kept
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Set the API's and Cellar's replicas back to 1, the charts' default, by removing CANJA-438's `replicas: 0`.
- Move production by the steps below, each checked before the next.

**Who runs what**, agreed with the user on 2026-12-28, in place of the task's "the user runs what changes a cluster" and this repo's CLAUDE.md, for this move only: Claude runs the cluster commands and asks before each one that changes something. The user approves the stop, switches servers off and on in Hetzner's console, runs `bootstrap/apply.sh`, merges, and checks the apps.

`old` is `kubectl --kubeconfig ~/.kube/lume-hetzner`, `new` is `kubectl --kubeconfig ~/.kube/canja-hetzner`. "Asks" marks what changes something.

### Before the day

- The user has the age key as a plain text file (not rich text): `bootstrap/apply.sh` copies it into the cluster as it is.
- `chore/canja-infrastructure` already holds CANJA-438 (d5cf969) and CANJA-439 (bcf7f3d), so it isn't landed whole: canja-server's configuration would reach the old server's Argo CD, which would start it there with an empty database.
- canja-backlog#136, CANJA-439's docs, stays open until the day: every landing is refused while it is.
- Until step 6 is done, nothing else is merged or landed in `canja-api`, `canja-cellar`, `canja-console` or here: a release would bring a new image into the move, and another landing would make `main` diverge.

### 1. Stop

1. The user silences `alertname =~ ".* unreachable"` in Grafana.
2. The user merges canja-backlog#136.
3. Asks: push a branch `chore/stop-production` at d5cf969, CANJA-438's commit, and land that branch, dry run first. Check: the dry run moves only `canja-infra`, from 1b6e8cc to d5cf969.
4. Check: the apply forgot 10 resources and destroyed none; `old -n lume get pods` shows no API or Cellar pod.

### 2. Count, back up, dump

1. Count every table's rows with `count.sql` below, and every kind of object by owner with `objects.sql`, both through `psql -X -q -At -v ON_ERROR_STOP=1 -d lume`; on `canja-server` it is `-d canja`. Without `-d`, psql reads the empty `postgres` database, and every comparison passes. Check: `count.sql` lists 27 tables, as on 2026-12-28.
2. Asks: a last backup, with `backup.yaml` below. Check: its phase is `completed`.
3. Dump, which only reads, to a file on the user's Mac, outside any repo:

   ```sh
   old -n lume exec -i lume-db-1 -c postgres -- pg_dump -Fc --no-owner --no-privileges lume > last.dump
   ```

4. Asks: copy it to `dumps/` in `lume-db-backups`, with `upload.yaml` below, which uses the Secret already in the cluster. Check: read back from the bucket, its SHA-256 is the file's.
5. Count again. Check: nothing changed since the first count.

### 3. Switch the old server off

1. Asks: `old -n argocd scale statefulset argocd-application-controller --replicas=0`. Check: its pod is gone.
2. The user shuts `lume-server` down in Hetzner's console ("Shutdown", not "Power off", so Postgres stops cleanly), and doesn't delete it. Check: it is off, and port 6443 doesn't answer.

### 4. Start canja-server

1. Asks: run #76's `plan` job again, whose Terraform is the same as bcf7f3d's, and read its new comment. Check: it destroys and replaces nothing.
2. Asks: land `chore/canja-infrastructure`, dry run first. Check: `canja-infra` moves from d5cf969 to bcf7f3d; the apply made the namespaces and Secrets on `canja-server`.
3. The user runs `KUBECONFIG=~/.kube/canja-hetzner bootstrap/apply.sh <age key file>`, from an up-to-date `main`.
4. Check: every application is synced and healthy, `canja-db` is healthy, `canja` has no tables, and the API and Cellar have no pod.

### 5. Restore

1. Asks:

   ```sh
   new -n canja exec -i canja-db-1 -c postgres -- pg_restore --role=canja_owner --no-owner --no-privileges \
     --single-transaction --exit-on-error -d canja < last.dump
   ```

2. Check: the counts list the same 27 tables with the same rows as step 2's, line by line, and so are the objects', with `canja_owner` for `lume_owner`.

### 6. Start production

1. The user merges this pull request, then its doc pull request. Asks: land.
2. Check, at once, since going back loses what is written from here on: no migration ran again; `/health` answers on `api.canja.pt` and `garrafeira.canja.pt`; the user signs in, changes a wine, opens a catalogue, uploads a photo and uses an agent.
3. The user ends the silence.
4. Asks: a backup on `canja-server`, `backup.yaml` with `canja-db-first`, `canja` and `canja-db` as its names. Once it is `completed`, asks: the scratch cluster in `scratch.yaml` below. It restarts once after the recovery; once it is healthy again, check: its counts are `canja-db`'s, apart from what was written since the backup. Asks: delete it.
5. Check the metrics, logs and uptime checks in Grafana.
6. The user deletes the age key file and, once the copy in the bucket is all they want, `last.dump`: it holds production's data.

### The way back

1. The user shuts `canja-server` down: it serves the same tunnel and follows the same `main`.
2. On `main`, undo CANJA-439 and set the replicas to 1, keeping CANJA-438's `removed` blocks and the `canja-db-backups` bucket and token. It goes through a pull request, whose plan is read before it merges: this path has had no plan yet.
3. The user switches `lume-server` on. Asks: run the apply again, since the one from the push fails while that server is off.
4. Asks: `old -n argocd scale statefulset argocd-application-controller --replicas=1`.

Before CANJA-439 lands (steps 1 to 3), going back is:

1. If it is off, the user switches `lume-server` on. Asks: its controller back to 1, as above.
2. Asks: on `chore/stop-production`, a commit on top of d5cf969 that removes `replicas: 0`, and land that branch. Never this pull request or `chore/canja-infrastructure`, which bring CANJA-439 with them.
3. `chore/canja-infrastructure` has then diverged from `main`, and is rebased before the move is tried again. The next try first needs a new commit that sets `replicas: 0`, landed as in step 1, with `chore/canja-infrastructure` rebased onto it: otherwise the rebase drops `replicas: 0` without a conflict, and the API would fill the empty database before the restore.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Rehearsed on 2026-12-28 in a local Postgres 18, with production's schema and Flyway's history and no other row: every relation, function, schema and type came back owned by `canja_owner`, with the same number of indexes, policies, triggers and constraints. A dump cut short is refused, and leaves nothing behind.
- The dump is in Postgres's custom format for that reason: a plain SQL file cut short would be committed as far as it went.
- `pg_restore` connects as `postgres`, over the pod's own socket, and `--role` makes `canja_owner` create everything, so no password is needed.
- The reviewer rehearsed it too, with every migration and thousands of made-up rows: the counts matched, and after `afterMigrate.sql`, which runs at the API's start, `canja_app` saw only its own account's rows and its changes were recorded.
- On the day of the rehearsal the database was 13 MB, with 27 tables, no extension but `plpgsql` and no large object.

<details><summary>count.sql</summary>

```sql
set default_transaction_read_only = on;
select format('select %L, count(*) from %I.%I', n.nspname||'.'||c.relname, n.nspname, c.relname)
from pg_class c join pg_namespace n on n.oid = c.relnamespace
where c.relkind in ('r','p') and n.nspname !~ '^pg_' and n.nspname <> 'information_schema' order by n.nspname, c.relname \gexec
```
</details>

<details><summary>objects.sql</summary>

```sql
select 'relation '||c.relkind::text||' '||pg_get_userbyid(c.relowner), count(*) from pg_class c join pg_namespace n on n.oid=c.relnamespace where n.nspname !~ '^pg_' and n.nspname<>'information_schema' group by 1
union all select 'function secdef='||p.prosecdef||' '||pg_get_userbyid(p.proowner), count(*) from pg_proc p join pg_namespace n on n.oid=p.pronamespace where n.nspname !~ '^pg_' and n.nspname<>'information_schema' group by 1
union all select 'schema '||pg_get_userbyid(nspowner), count(*) from pg_namespace where nspname !~ '^pg_' and nspname<>'information_schema' group by 1
union all select 'type '||pg_get_userbyid(t.typowner), count(*) from pg_type t join pg_namespace n on n.oid=t.typnamespace where n.nspname !~ '^pg_' and n.nspname<>'information_schema' group by 1
union all select 'collation '||pg_get_userbyid(l.collowner), count(*) from pg_collation l join pg_namespace n on n.oid=l.collnamespace where n.nspname !~ '^pg_' and n.nspname<>'information_schema' group by 1
union all select 'policy', count(*) from pg_policy union all select 'trigger', count(*) from pg_trigger where not tgisinternal
union all select 'index', count(*) from pg_index i join pg_class c on c.oid=i.indrelid join pg_namespace n on n.oid=c.relnamespace where n.nspname !~ '^pg_' and n.nspname<>'information_schema'
union all select 'constraint', count(*) from pg_constraint c join pg_namespace n on n.oid=c.connamespace where n.nspname !~ '^pg_' and n.nspname<>'information_schema'
union all select 'forced rls', count(*) from pg_class where relforcerowsecurity
union all select 'large objects', count(*) from pg_largeobject_metadata order by 1;
```
</details>

<details><summary>backup.yaml</summary>

```yaml
apiVersion: postgresql.cnpg.io/v1
kind: Backup
metadata:
  name: lume-db-last
  namespace: lume
spec:
  cluster:
    name: lume-db
  method: plugin
  pluginConfiguration:
    name: barman-cloud.cloudnative-pg.io
```
</details>

<details><summary>upload.yaml</summary>

The dump is piped to `aws s3 cp - s3://lume-db-backups/dumps/last.dump` in this pod, read back through `sha256sum`, and the pod is deleted.

```yaml
apiVersion: v1
kind: Pod
metadata:
  name: dump-upload
  namespace: lume
spec:
  restartPolicy: Never
  automountServiceAccountToken: false
  containers:
    - name: aws
      image: amazon/aws-cli:2.43.2
      command: [sleep, "1800"]
      env:
        - name: AWS_ENDPOINT_URL
          value: https://eb8ff1aa6ee6b3d8f491b09af22e8f6c.eu.r2.cloudflarestorage.com
        - name: AWS_REQUEST_CHECKSUM_CALCULATION
          value: when_required
        - name: AWS_RESPONSE_CHECKSUM_VALIDATION
          value: when_required
        - name: AWS_ACCESS_KEY_ID
          valueFrom: { secretKeyRef: { name: lume-db-backups, key: ACCESS_KEY_ID } }
        - name: AWS_SECRET_ACCESS_KEY
          valueFrom: { secretKeyRef: { name: lume-db-backups, key: ACCESS_SECRET_KEY } }
        - name: AWS_REGION
          valueFrom: { secretKeyRef: { name: lume-db-backups, key: REGION } }
```
</details>

<details><summary>scratch.yaml</summary>

It has no WAL archiver, so it writes nothing to the bucket.

```yaml
apiVersion: postgresql.cnpg.io/v1
kind: Cluster
metadata:
  name: canja-db-scratch
  namespace: canja
spec:
  instances: 1
  imageName: ghcr.io/cloudnative-pg/postgresql:18.7-standard-trixie
  enableSuperuserAccess: false
  enablePDB: false
  storage:
    storageClass: local-path
    size: 20Gi
  bootstrap:
    recovery:
      source: canja-db
      database: canja
      owner: canja_owner
      secret:
        name: canja-db-owner
  externalClusters:
    - name: canja-db
      plugin:
        name: barman-cloud.cloudnative-pg.io
        parameters:
          barmanObjectName: canja-db-backups
          serverName: canja-db
```
</details>
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/76
<!-- SECTION:FINAL_SUMMARY:END -->
