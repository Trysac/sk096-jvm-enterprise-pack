# Process log

## Time

Start 2026-12-04T15:19:31Z. Total: see the final report of the build run.

## Tokens

<!-- tokens: filled by orchestrator -->

## Errors, causes and fixes

| Step | Error | Cause | Fix |
|------|-------|-------|-----|
| detect.sh | payment-webhook and no-payments fixtures could route wrongly | marker search ran on the full path, so a temp or fixture folder name like payments matched | list files relative to the project dir with cd and find . |
| check.sh | frontmatter and README checks failed on first run | SKILL.md and README.md did not exist yet | wrote both files, reran |
| setup | component repos not found as local folders | they were not cloned under the work root | read short SHAs from the remote main branch for the manifest |

## Decisions

- Fixture files carry a .txt suffix; check.sh restores real names in a temp dir.
- Lite skill routes by name and vendors no pro text.
- Bundle price USD 49 against USD 60 for the five skills.

## Verification

- `sh scripts/check.sh` : six fixtures plus bad-input passed before the docs existed; final run recorded in the report.
