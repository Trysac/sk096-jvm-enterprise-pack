# Usage

## Detect the stack

```
sh skill/jvm-enterprise-pack/scripts/detect.sh <project-dir>
```

The script lists file names under the directory and prints `key=value` lines. It never opens file contents, never runs project code and never touches the network.

| Key | Meaning |
|-----|---------|
| jvm | yes when a build file or a .java/.kt/.kts file exists |
| build | none, maven, gradle or maven+gradle |
| language | none, java, kotlin or java+kotlin |
| db | SQL files, migration or changelog folders, repository classes |
| queue | kafka, rabbit, sqs, jms or queue names |
| payment | stripe, paypal, adyen, payment, billing, webhook names |
| tenant | any file name containing tenant |
| route | comma list of component skills to run, or none |
| skipped | skills left out, each with a reason, or none |

## Exit codes

0 success; 2 missing or wrong argument.

## Run the checks

```
sh scripts/check.sh
```

Fixtures live in `tests/fixtures/<name>/`. Every file carries a `.txt` suffix so build names such as pom.xml are not present in the repo; `check.sh` copies the fixture to a temp directory, strips the suffix and runs the script. Expected output is in `tests/expected/<name>.txt`.

## Use with an agent

Load `skill/jvm-enterprise-pack/SKILL.md`, run the script, then call the component skills in the order given by the flow.
