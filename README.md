# sk096 jvm-enterprise-pack

Backend JVM review bundle: schema, tenant isolation, payment webhooks, contracts and a refactor plan, one workflow.
This repo is the public, docs-only lite edition: a routing skill plus a stack-detection shell script. No code is compiled.

## Skills in the bundle

| Id | Skill | Individual price |
|----|-------|------------------|
| sk073 | schema-index-design-review | USD 12 |
| sk087 | multitenant-saas-isolation-review | USD 12 |
| sk088 | webhook-payment-idempotency-review | USD 12 |
| sk092 | contract-testing-pact | USD 12 |
| sk089 | strangler-refactor-plan | USD 12 |

Bought separately: USD 60. Bundle: USD 49. The paid pack adds review order, cross-skill deduplication and one prioritized report.

## Install

Copy `skill/jvm-enterprise-pack/` into your agent skills folder. Nothing to build.

## Usage

```
sh skill/jvm-enterprise-pack/scripts/detect.sh <project-dir>
```

Example output for a Maven project with a database and tenant code:

```
jvm=yes
build=maven
language=java
db=yes
queue=no
payment=no
tenant=yes
route=sk073,sk087,sk092,sk089
skipped=sk088:no-payment-markers
```

Then follow the 8-step flow in `skill/jvm-enterprise-pack/SKILL.md`.

## Exit codes

- 0 detection done
- 2 usage error or missing directory

`scripts/check.sh` exits 0 only when all fixtures, frontmatter and README size pass.

## Docs

- `docs/usage.md` how to run and read the output
- `docs/rules.md` routing rules
- `docs/process-log.md` development record
- `tests/fixtures/` six fixture projects (files stored with a .txt suffix)

License: MIT.
