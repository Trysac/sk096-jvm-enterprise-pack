---
name: jvm-enterprise-pack
description: "Orchestrates a full JVM backend review: schema and indexes, tenant isolation, payment webhooks, consumer contracts and an incremental refactor plan. Use for end-to-end review of Spring, Java or Kotlin services."
metadata:
  version: "1.0.0"
---

# JVM Enterprise Pack (lite orchestrator)

Routes an end-to-end review of a JVM backend to five component skills and merges their findings into one report. This lite file holds only the routing and the flow; the review rules live in the component skills.

## When to use

- The user asks for an integral review of a Spring, Java or Kotlin backend.
- The request mentions several areas at once: data, tenants, payments, contracts.

## When NOT to use

- A single focused review: call the specific skill, such as spring-boot3-review or flaky-test-triage, directly.
- Non-JVM services: the pack routes to Java and Kotlin skills.
- Spring Boot 2 to 3 upgrades: use spring-boot-2to3-migration.
- Infrastructure review: use cloud-finops-iac-pack.
- Installed sub-skills missing: the router only sequences skills that are installed.

## Component skills (by name)

| Id | Skill | Area |
|----|-------|------|
| sk073 | schema-index-design-review | schema, constraints, indexes (base step) |
| sk087 | multitenant-saas-isolation-review | tenant leaks in queries, cache, queues, files |
| sk088 | webhook-payment-idempotency-review | signature, retries, duplicates, reconciliation |
| sk092 | contract-testing-pact | consumer-provider contracts and verification |
| sk089 | strangler-refactor-plan | turns findings into verifiable steps with a return point |

## Flow

1. Inventory: run `sh scripts/detect.sh <project-dir>` to find build tool (Maven or Gradle), language, database, queue and payment markers. Decide which skills apply from the `route=` line.
2. Run sk073 on the migrations and queries the user provides.
3. Run sk087 using the model from step 2 (tenant column, cache keys, file paths).
4. Run sk088 if webhooks or payments exist; otherwise skip it and record the reason from the `skipped=` line.
5. Run sk092 on the service-to-service integrations detected.
6. Consolidate: merge duplicate findings, assign severity and effort.
7. Run sk089 on the high-severity findings to order the refactor.
8. Emit the consolidated report.

## Report headings

Executive summary (top 3 risks); Scope and omissions; Findings table (id, source skill, severity, effort, evidence file:line); Dependency map between findings; Plan by waves (quick, structural); Recommended contract tests; Assumptions and limits.

## Running the script

`detect.sh` takes the project directory as its only argument, reads file names only and never executes project code. Output is `key=value` lines: jvm, build, language, db, queue, payment, tenant, route, skipped. Exit 0 on success, 2 on a missing directory.

## Limits

- Detection is by file names; it can miss or over-match. Confirm the route with the user.
- Review the user's own code only. Nothing is compiled or executed.
- The detailed rules, deduplication and severity tables, and the report template belong to the pro edition.
